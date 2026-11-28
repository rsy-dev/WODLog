import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

const androidBannerUnit = String.fromEnvironment('ADMOB_ANDROID_BANNER_UNIT');

bool get liveAndroidAdsConfigured =>
    kReleaseMode &&
    !kIsWeb &&
    !const bool.fromEnvironment('ADMOB_DEVICE_QA') &&
    defaultTargetPlatform == TargetPlatform.android &&
    androidBannerUnit.isNotEmpty;

final adConsent = AdConsent();

class AdConsent extends ChangeNotifier {
  bool? adsAllowed;
  bool privacyOptionsRequired = false;
  Future<bool>? _startup;
  bool _showingOptions = false;

  Future<bool> initialize() => _startup ??= _initialize();

  Future<bool> _initialize() async {
    final info = ConsentInformation.instance;
    try {
      final updated = Completer<bool>();
      info.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () => updated.complete(true),
        (_) => updated.complete(false),
      );
      if (!await updated.future.timeout(const Duration(seconds: 20))) {
        return false;
      }
      final dismissed = Completer<bool>();
      await ConsentForm.loadAndShowConsentFormIfRequired(
        (error) => dismissed.complete(error == null),
      );
      return await _readStatus(allowAds: await dismissed.future);
    } catch (_) {
      return false;
    }
  }

  Future<bool> _readStatus({required bool allowAds}) async {
    final info = ConsentInformation.instance;
    privacyOptionsRequired =
        await info.getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
    adsAllowed = allowAds && await info.canRequestAds();
    notifyListeners();
    return adsAllowed!;
  }

  Future<void> showPrivacyOptions() async {
    if (_showingOptions) return;
    _showingOptions = true;
    adsAllowed = false;
    notifyListeners();
    try {
      final dismissed = Completer<bool>();
      await ConsentForm.showPrivacyOptionsForm(
        (error) => dismissed.complete(error == null),
      );
      await _readStatus(allowAds: await dismissed.future);
    } catch (_) {
      // The banner stays hidden while consent cannot be confirmed.
    } finally {
      _showingOptions = false;
    }
  }
}
