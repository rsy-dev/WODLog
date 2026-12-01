import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/app.dart';
import 'features/ads/ad_consent.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  runApp(const ProviderScope(child: WodLogApp()));
  if (liveAndroidAdsConfigured) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(adConsent.initialize());
    });
  }
}
