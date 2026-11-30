import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:wodlog/features/ads/ad_privacy.dart';

class FakeAdGateway implements AdultAdGateway {
  final calls = <String>[];
  bool permitted = true;
  String? failAt;
  Completer<void>? pendingUpdate;
  PrivacyOptionsRequirementStatus status =
      PrivacyOptionsRequirementStatus.required;

  Future<void> step(String name) async {
    calls.add(name);
    if (name == failAt) throw StateError(name);
  }

  @override
  Future<void> updateConsent() async {
    await step('update');
    await pendingUpdate?.future;
  }

  @override
  Future<void> consentForm() => step('form');
  @override
  Future<void> privacyOptions() => step('options');
  @override
  Future<bool> canRequestAds() async {
    await step('permission');
    return permitted;
  }

  @override
  Future<PrivacyOptionsRequirementStatus> privacyOptionsStatus() async {
    await step('status');
    return status;
  }

  @override
  Future<void> configure() => step('configure');
  @override
  Future<void> initialize() => step('initialize');
}
