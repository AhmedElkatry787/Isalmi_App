import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class TasbehView extends StatefulWidget {
  const TasbehView({super.key});

  @override
  State<TasbehView> createState() => _TasbehViewState();
}

class _TasbehViewState extends State<TasbehView> {
  int counter = 0;

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
          children: [
            Assets.images.tasbeehBackgroundImg.image(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Assets.images.headerImg.image(),
                SizedBox(height: 20),
                Text(
                  'سَبِّحِ اسْمَ رَبِّكَ الأعلى ',
                  style:  TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 30),
                GestureDetector(
                  onTap: incrementCounter,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Assets.images.sebha.image(),
                      Positioned(
                        top: 200,
                        child: Column(
                          children: [
                            Text(
                              'سبحان الله',
                              style:  TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              '$counter',
                              style:  TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
            ],
            ),
          ],
        ),
    );
  }
}
