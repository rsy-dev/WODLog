import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
// SDK channel codecs are necessary to inspect the actual native arguments.
// ignore: implementation_imports
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
// ignore: implementation_imports
import 'package:google_mobile_ads/src/ump/user_messaging_codec.dart';
import 'package:wodlog/features/ads/ad_privacy.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ads = MethodChannel(
    'plugins.flutter.io/google_mobile_ads',
    StandardMethodCodec(AdMessageCodec()),
  );
  final ump = MethodChannel(
    'plugins.flutter.io/google_mobile_ads/ump',
    StandardMethodCodec(UserMessagingCodec()),
  );
  final calls = <MethodCall>[];
  setUp(() {
    calls.clear();
    for (final channel in [ads, ump]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            switch (call.method) {
              case 'ConsentInformation#canRequestAds':
                return true;
              case 'ConsentInformation#getPrivacyOptionsRequirementStatus':
                return 1;
              case 'MobileAds#initialize':
                return InitializationStatus(<String, AdapterStatus>{});
            }
            return null;
          });
    }
  });
  tearDown(() {
    for (final channel in [ads, ump]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    }
  });
  test(
    'real adapter sends adult UMP parameters and G before initialization',
    () async {
      final controller = AdPrivacyController(
        GoogleAdultAdGateway(),
        environmentAllowed: true,
      );
      await controller.selectAge(AgeRange.adult);
      expect(controller.ready, isTrue);
      final params =
          calls.first.arguments['params'] as ConsentRequestParameters;
      expect(params.tagForUnderAgeOfConsent, isFalse);
      final methods = calls.map((c) => c.method).toList();
      expect(
        methods.indexOf('ConsentInformation#canRequestAds'),
        lessThan(methods.indexOf('MobileAds#initialize')),
      );
      final config = calls.firstWhere(
        (c) => c.method == 'MobileAds#updateRequestConfiguration',
      );
      expect(config.arguments['maxAdContentRating'], MaxAdContentRating.g);
      expect(
        methods.indexOf(config.method),
        lessThan(methods.indexOf('MobileAds#initialize')),
      );
      controller.dispose();
    },
  );
  test(
    'real adapter makes no native call for under-18 and declined answers',
    () async {
      for (final age in [AgeRange.under18, AgeRange.declined]) {
        final controller = AdPrivacyController(
          GoogleAdultAdGateway(),
          environmentAllowed: true,
        );
        await controller.selectAge(age);
        expect(calls, isEmpty);
        controller.dispose();
      }
    },
  );
}
