import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class SebhaIntro extends StatelessWidget {
  const SebhaIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Assets.images.headerImg.image(
              width: 300,
              height: 200,
            ),
            SizedBox(height: 20),
            Assets.images.welecmimg4.image(
              width: 400,
              height: 400,
            ),
            SizedBox(height: 30),
            Text(
              'Bearish ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 30 ),
            Text(
              'Praise the name of your Lord, the Most High.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: AppColors.primary,
              ),
            ),
              
          ],
        ),
      ),
    );
  }
}