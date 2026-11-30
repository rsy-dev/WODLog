import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wodlog/features/ads/ad_privacy.dart';
import 'package:wodlog/features/ads/ad_privacy_card.dart';
import 'package:wodlog/l10n/generated/app_localizations.dart';

import 'fake_ad_gateway.dart';

void main() {
  for (final locale in [const Locale('en'), const Locale('ko')]) {
    testWidgets(
      'neutral age choices fit narrow large-text $locale without DOB',
      (tester) async {
        final sdk = FakeAdGateway();
        final controller = AdPrivacyController(sdk, environmentAllowed: true);
        tester.view.physicalSize = const Size(320, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [adPrivacyProvider.overrideWithValue(controller)],
            child: MaterialApp(
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: MediaQuery(
                data: const MediaQueryData(textScaler: TextScaler.linear(1.8)),
                child: const Scaffold(
                  body: SingleChildScrollView(child: AdPrivacyCard()),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(OutlinedButton), findsNWidgets(3));
        expect(find.byType(TextField), findsNothing);
        expect(sdk.calls, isEmpty);
        final l10n = AppLocalizations.of(
          tester.element(find.byType(AdPrivacyCard)),
        )!;
        await tester.ensureVisible(find.text(l10n.adAgeUnder18));
        await tester.tap(find.text(l10n.adAgeUnder18));
        await tester.pumpAndSettle();
        expect(controller.age, AgeRange.under18);
        expect(sdk.calls, isEmpty);
        expect(find.text(l10n.adAgeAdult), findsNothing);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
      },
    );
  }
}
