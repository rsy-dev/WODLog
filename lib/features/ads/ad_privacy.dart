import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

enum AgeRange { unknown, under18, adult, declined }

/// The store path stays off: no market has been cleared and only sample IDs exist.
bool get testAdsAvailable =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) &&
    (kDebugMode || const bool.fromEnvironment('ADMOB_DEVICE_QA')) &&
    const bool.fromEnvironment('ADMOB_TEST_ADS', defaultValue: true);

final adPrivacyProvider = Provider<AdPrivacyController>((ref) {
  final controller = AdPrivacyController(
    GoogleAdultAdGateway(),
    environmentAllowed: testAdsAvailable,
  );
  WidgetsBinding.instance.addObserver(controller);
  ref.onDispose(() {
    WidgetsBinding.instance.removeObserver(controller);
    controller.dispose();
  });
  return controller;
});

/// Kept separate so tests can prove no SDK call happens for a non-adult.
abstract interface class AdultAdGateway {
  Future<void> updateConsent();
  Future<void> consentForm();
  Future<bool> canRequestAds();
  Future<PrivacyOptionsRequirementStatus> privacyOptionsStatus();
  Future<void> privacyOptions();
  Future<void> configure();
  Future<void> initialize();
}

class GoogleAdultAdGateway implements AdultAdGateway {
  @override
  Future<void> updateConsent() {
    final result = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      // This gateway is reachable only after an explicit adult selection.
      ConsentRequestParameters(tagForUnderAgeOfConsent: false),
      () => result.complete(),
      (error) => result.completeError(error),
    );
    return result.future;
  }

  Future<void> _form(
    Future<void> Function(OnConsentFormDismissedListener) show,
  ) async {
    FormError? failure;
    await show((error) => failure = error);
    if (failure != null) throw failure!;
  }

  @override
  Future<void> consentForm() =>
      _form(ConsentForm.loadAndShowConsentFormIfRequired);
  @override
  Future<void> privacyOptions() => _form(ConsentForm.showPrivacyOptionsForm);
  @override
  Future<bool> canRequestAds() => ConsentInformation.instance.canRequestAds();
  @override
  Future<PrivacyOptionsRequirementStatus> privacyOptionsStatus() =>
      ConsentInformation.instance.getPrivacyOptionsRequirementStatus();
  @override
  Future<void> configure() => MobileAds.instance.updateRequestConfiguration(
    RequestConfiguration(maxAdContentRating: MaxAdContentRating.g),
  );
  @override
  Future<void> initialize() async {
    await MobileAds.instance.initialize();
  }
}

/// Age is session-local, never persisted or sent to a server by WODLog.
/// A non-adult answer cannot be changed to adult during this process.
class AdPrivacyController extends ChangeNotifier with WidgetsBindingObserver {
  AdPrivacyController(this._gateway, {required this.environmentAllowed});
  final AdultAdGateway _gateway;
  final bool environmentAllowed;
  AgeRange age = AgeRange.unknown;
  bool ready = false;
  bool busy = false;
  bool failed = false;
  bool privacyOptionsRequired = false;
  bool _initialized = false;
  bool _stopped = false;
  bool _disposed = false;
  int _generation = 0;

  bool get _adultAllowed =>
      !_disposed && environmentAllowed && age == AgeRange.adult;
  bool get _eligible => _adultAllowed && !_stopped;
  bool _current(int generation) => _adultAllowed && generation == _generation;

  Future<void> selectAge(AgeRange value) async {
    if (age != AgeRange.unknown || value == AgeRange.unknown || _disposed) {
      return;
    }
    age = value;
    notifyListeners();
    if (_eligible) await refresh();
  }

  Future<void> refresh({bool showOptions = false}) async {
    if (!(showOptions ? _adultAllowed : _eligible) || busy) return;
    final generation = ++_generation;
    ready = false;
    busy = true;
    failed = false;
    notifyListeners();
    try {
      if (showOptions) {
        if (!privacyOptionsRequired) return;
        // Give the widget tree time to dispose any auto-refreshing banner.
        await WidgetsBinding.instance.endOfFrame;
        if (!_current(generation)) return;
        await _gateway.privacyOptions();
      } else {
        await _gateway.updateConsent();
        if (!_current(generation)) return;
        await _gateway.consentForm();
      }
      if (!_current(generation)) return;
      final status = await _gateway.privacyOptionsStatus();
      if (!_current(generation)) return;
      privacyOptionsRequired =
          status == PrivacyOptionsRequirementStatus.required;
      if (status == PrivacyOptionsRequirementStatus.unknown) return;
      final permitted = await _gateway.canRequestAds();
      if (!_current(generation) || !permitted || !_eligible) return;
      await _gateway.configure();
      if (!_current(generation)) return;
      if (!_initialized) {
        await _gateway.initialize();
        _initialized = true;
      }
      if (!_current(generation)) return;
      ready = true;
    } catch (_) {
      // Never fall back to consent cached before this launch on an error.
      if (!_disposed) failed = true;
    } finally {
      busy = false;
      if (!_disposed) notifyListeners();
    }
  }

  /// Stops this session; no promise to unload the native SDK after adult use.
  void stop() {
    _stopped = true;
    _generation++;
    ready = false;
    if (!_disposed) notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // A shared device must not inherit the previous adult's active session.
      stop();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _generation++;
    super.dispose();
  }
}
