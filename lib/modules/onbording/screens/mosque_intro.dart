import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class MosqueIntro extends StatelessWidget {
  const MosqueIntro({super.key});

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
            Assets.images.welecmimg2.image(
              width: 400,
              height: 400,
            ),
            SizedBox(height: 30),
            Text(
              'Welcome to Islami App',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 30),
            Text(
              'We  Are Very Excited To Have You In Our Community.',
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