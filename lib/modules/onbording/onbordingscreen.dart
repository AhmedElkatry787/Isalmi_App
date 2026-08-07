import 'package:flutter/material.dart';
import 'package:islami_app/core/app_routes/app_routes_name.dart';
import 'package:islami_app/core/services/first_launch_service.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/onbording/screens/mosque_intro.dart';
import 'package:islami_app/modules/onbording/screens/quran_intro.dart';
import 'package:islami_app/modules/onbording/screens/radio_intro.dart';
import 'package:islami_app/modules/onbording/screens/sebha_intro.dart';
import 'package:islami_app/modules/onbording/screens/welecom_intro.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBordingScreen extends StatefulWidget {
  const OnBordingScreen({super.key});

  @override
  State<OnBordingScreen> createState() => _OnBordingScreenState();
}

class _OnBordingScreenState extends State<OnBordingScreen> {
  int currentPage = 0;
  late final PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                controller: pageController,
                children: [
                  WelcomeIntro(),
                  MosqueIntro(),
                  QuranIntro(),
                  SebhaIntro(),
                  RadioIntro(),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentPage == 0
                    ? const SizedBox(width: 50)
                    : TextButton(
                        onPressed: () {
                          pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text(
                          "Back",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                          ),
                        ),
                      ),

                SmoothPageIndicator(
                  controller: pageController,
                  count: 5,
                  effect: WormEffect(
                    dotHeight: 12,
                    dotWidth: 12,
                    activeDotColor: AppColors.primary,
                    dotColor: AppColors.primary.withValues(alpha: 0.5),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    if (currentPage == 4) {
                      final navigator = Navigator.of(context);
                      await FirstLaunchService.markOnboardingComplete();
                      navigator.pushNamedAndRemoveUntil(
                        AppRoutesName.layout,
                        (route) => false,
                      );
                    } else {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    currentPage == 4 ? "Finish" : "Next",
                    style: TextStyle(color: AppColors.primary, fontSize: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
