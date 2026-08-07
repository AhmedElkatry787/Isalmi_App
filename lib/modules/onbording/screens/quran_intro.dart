import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class QuranIntro extends StatelessWidget {
  const QuranIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Assets.images.headerImg.image(width: 300, height: 200),
            SizedBox(height: 20),
            Assets.images.welecmimg3.image(width: 400, height: 400),
            SizedBox(height: 30),
            Text(
              'Reading the Quran',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Read, and your Lord is the Most Generous.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
