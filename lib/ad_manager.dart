import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


class AdManager {
  static BannerAd? bannerAd;
  static InterstitialAd? interstitialAd;

  static void loadBannerAd() {
    bannerAd = BannerAd(
      adUnitId: '<YOUR_BANNER_AD_UNIT_ID>',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    )..load();
  }

  static Widget bannerAdWidget() {
    if (bannerAd == null) return const SizedBox.shrink();
    return AdWidget(ad: bannerAd!);
  }

  static void loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: '<YOUR_INTERSTITIAL_AD_UNIT_ID>',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => interstitialAd = ad,
        onAdFailedToLoad: (error) => interstitialAd = null,
      ),
    );
  }

  static void showInterstitialAd() {
    if (interstitialAd != null) {
      interstitialAd!.show();
      loadInterstitialAd(); // Load next ad
    }
  }
}
