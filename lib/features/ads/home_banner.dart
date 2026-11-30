import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ad_privacy.dart';

/// No production ad path until real app/unit IDs and consent are configured.
String? testBannerUnit({
  required TargetPlatform platform,
  required bool web,
  required bool debug,
  required bool enabled,
}) {
  if (web || !debug || !enabled) return null;
  return switch (platform) {
    TargetPlatform.android => 'ca-app-pub-3940256099942544/9214589741',
    TargetPlatform.iOS => 'ca-app-pub-3940256099942544/2435281174',
    _ => null,
  };
}

/// One anchored banner at the end of the home content.
class HomeBanner extends ConsumerWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final privacy = ref.watch(adPrivacyProvider);
    return AnimatedBuilder(
      animation: privacy,
      builder: (context, _) => privacy.ready
          ? _buildBanner(context, privacy)
          : const SizedBox.shrink(),
    );
  }

  Widget _buildBanner(BuildContext context, AdPrivacyController privacy) {
    final unit = testBannerUnit(
      platform: defaultTargetPlatform,
      web: kIsWeb,
      debug: kDebugMode || const bool.fromEnvironment('ADMOB_DEVICE_QA'),
      enabled: const bool.fromEnvironment('ADMOB_TEST_ADS', defaultValue: true),
    );
    // Inactive navigation branches must not keep refreshing invisible ads.
    if (unit == null ||
        !TickerMode.valuesOf(context).enabled ||
        MediaQuery.viewInsetsOf(context).bottom > 0 ||
        MediaQuery.sizeOf(context).height < 600) {
      return const SizedBox.shrink();
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        if (!constraints.hasBoundedWidth) return const SizedBox.shrink();
        final width = constraints.maxWidth.floor();
        if (width < 320) return const SizedBox.shrink();
        return _Banner(
          key: ValueKey((unit, width, MediaQuery.orientationOf(context))),
          unit: unit,
          width: width,
          privacy: privacy,
        );
      },
    );
  }
}

class _Banner extends StatefulWidget {
  const _Banner({
    required this.unit,
    required this.width,
    required this.privacy,
    super.key,
  });
  final String unit;
  final int width;
  final AdPrivacyController privacy;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> {
  BannerAd? _ad;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    widget.privacy.addListener(_privacyChanged);
    unawaited(_load());
  }

  void _privacyChanged() {
    if (!widget.privacy.ready) {
      _removeAd();
      if (mounted) setState(() => _loaded = false);
    }
  }

  Future<void> _load() async {
    try {
      if (!widget.privacy.ready || !mounted) return;
      final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSize(
        widget.width,
      );
      if (!mounted ||
          !widget.privacy.ready ||
          size == null ||
          size.height <= 0) {
        return;
      }
      final ad = BannerAd(
        adUnitId: widget.unit,
        size: size,
        request: const AdRequest(nonPersonalizedAds: true),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (!mounted || !widget.privacy.ready || !identical(ad, _ad)) {
              return;
            }
            setState(() => _loaded = true);
          },
          onAdFailedToLoad: (ad, error) {
            if (!mounted || !widget.privacy.ready || !identical(ad, _ad)) {
              return;
            }
            _removeAd();
            setState(() => _loaded = false);
          },
        ),
      );
      _ad = ad;
      await ad.load();
    } catch (_) {
      // Ads never block local workout logging, including plugin/network errors.
      if (mounted) {
        _removeAd();
        setState(() => _loaded = false);
      }
    }
  }

  void _removeAd() {
    final ad = _ad;
    _ad = null;
    if (ad != null) unawaited(ad.dispose().catchError((Object _) {}));
  }

  @override
  void dispose() {
    widget.privacy.removeListener(_privacyChanged);
    _removeAd();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (!_loaded || ad == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Center(
        heightFactor: 1,
        child: SizedBox(
          width: ad.size.width.toDouble(),
          height: ad.size.height.toDouble(),
          child: AdWidget(ad: ad),
        ),
      ),
    );
  }
}
