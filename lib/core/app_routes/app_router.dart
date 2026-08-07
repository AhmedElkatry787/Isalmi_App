import 'package:flutter/material.dart';
import 'package:islami_app/core/app_routes/app_routes_name.dart';
import 'package:islami_app/modules/layout/layout_view.dart';
import 'package:islami_app/modules/layout/quran/quran_details_view.dart';
import 'package:islami_app/modules/onbording/onbordingscreen.dart';
import 'package:islami_app/modules/splash/splash_view.dart';

abstract class AppRouter {
  static Map<String, Widget Function(BuildContext)> routes = {
    AppRoutesName.initial: (context) => const SplashView(),
    AppRoutesName.onboarding: (context) => const OnBordingScreen(),
    AppRoutesName.layout: (context) => const LayoutView(),
    AppRoutesName.quranDetails: (context) => const QuranDetailsView(),
  };
}
