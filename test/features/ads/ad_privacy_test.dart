import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:wodlog/features/ads/ad_privacy.dart';

import 'fake_ad_gateway.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final age in [AgeRange.unknown, AgeRange.under18, AgeRange.declined]) {
    test(
      '$age makes no SDK calls, including UMP, or upgrade after refusal',
      () async {
        final sdk = FakeAdGateway();
        final controller = AdPrivacyController(sdk, environmentAllowed: true);
        await controller.selectAge(age);
        await controller.refresh();
        await controller.refresh(showOptions: true);
        if (age != AgeRange.unknown) await controller.selectAge(AgeRange.adult);
        expect(controller.ready, isFalse);
        expect(sdk.calls, isEmpty);
        controller.dispose();
      },
    );
  }
  test('uncleared environment blocks even an adult before UMP', () async {
    final sdk = FakeAdGateway();
    final controller = AdPrivacyController(sdk, environmentAllowed: false);
    await controller.selectAge(AgeRange.adult);
    expect(sdk.calls, isEmpty);
    expect(controller.ready, isFalse);
    controller.dispose();
  });
  test('adult waits for refreshed UMP and permission before configuring and initializing', () async {
    final sdk = FakeAdGateway()..pendingUpdate = Completer<void>();
    final controller = AdPrivacyController(sdk, environmentAllowed: true);
    final selecting = controller.selectAge(AgeRange.adult);
    await Future<void>.delayed(Duration.zero);
    expect(controller.ready, isFalse);
    expect(sdk.calls, ['update']);
    await controller.refresh(); // Duplicate trigger cannot start another form.
    sdk.pendingUpdate!.complete();
    await selecting;
    expect(sdk.calls, [
      'update',
      'form',
      'status',
      'permission',
      'configure',
      'initialize',
    ]);
    expect(controller.ready, isTrue);
    await controller.refresh();
    expect(sdk.calls.where((s) => s == 'initialize'), hasLength(1));
    controller.dispose();
  });
  for (final failure in [
    'update',
    'form',
    'status',
    'permission',
    'configure',
    'initialize',
  ]) {
    test(
      '$failure error fails closed without cached-consent fallback',
      () async {
        final sdk = FakeAdGateway()..failAt = failure;
        final controller = AdPrivacyController(sdk, environmentAllowed: true);
        await controller.selectAge(AgeRange.adult);
        expect(controller.ready, isFalse);
        expect(controller.failed, isTrue);
        expect(sdk.calls.last, failure);
        controller.dispose();
      },
    );
  }
  test('denial and unknown privacy status never initialize', () async {
    for (final unknown in [false, true]) {
      final sdk = FakeAdGateway()..permitted = false;
      if (unknown) sdk.status = PrivacyOptionsRequirementStatus.unknown;
      final controller = AdPrivacyController(sdk, environmentAllowed: true);
      await controller.selectAge(AgeRange.adult);
      expect(controller.ready, isFalse);
      expect(sdk.calls, isNot(contains('initialize')));
      controller.dispose();
    }
  });
  test(
    'background and stop invalidate in-flight consent; no SDK initialization',
    () async {
      final sdk = FakeAdGateway()..pendingUpdate = Completer<void>();
      final controller = AdPrivacyController(sdk, environmentAllowed: true);
      final selecting = controller.selectAge(AgeRange.adult);
      await Future<void>.delayed(Duration.zero);
      controller.didChangeAppLifecycleState(AppLifecycleState.paused);
      sdk.pendingUpdate!.complete();
      await selecting;
      await controller.refresh();
      expect(sdk.calls, ['update']);
      expect(controller.ready, isFalse);
      controller.dispose();
    },
  );
  testWidgets(
    'privacy options revoke readiness before opening and remain available after stop',
    (tester) async {
      final sdk = FakeAdGateway();
      final controller = AdPrivacyController(sdk, environmentAllowed: true);
      await controller.selectAge(AgeRange.adult);
      expect(controller.ready, isTrue);
      sdk.permitted = false;
      final options = controller.refresh(showOptions: true);
      expect(controller.ready, isFalse);
      await tester.pump();
      await options;
      expect(sdk.calls, contains('options'));
      expect(controller.ready, isFalse);
      controller.stop();
      final second = controller.refresh(showOptions: true);
      await tester.pump();
      await second;
      expect(sdk.calls.where((s) => s == 'options'), hasLength(2));
      controller.dispose();
    },
  );
}
