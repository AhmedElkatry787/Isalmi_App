import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/layout/radio/widgets/radio_card.dart';

import '../../../core/theme/app_colors.dart';

class RadioView extends StatelessWidget {
  const RadioView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Assets.images.radioBackgroundImg.image(
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Assets.images.headerImg.image(),
                SizedBox(height: 20),
                Row(
                  spacing: 20,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      width: 185,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.primary,
                      ),
                      child: Text(
                          'Radio',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.dark,
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      width: 185,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.dark.withOpacity(0.5),
                      ),
                      child: Text(
                        'Reciters',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.light,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Expanded(
                    child: ListView(
                      children: [
                        RadioCard(
                          title: 'Radio Ibrahim Al-Akdar',
                          isPlaying: true,
                        ),
                        RadioCard(
                          title: 'Radio Al-Qaria Yassen',
                          isPlaying: false,
                        ),
                        RadioCard(
                          title: 'Radio Ahmed Al-trabulsi',
                          isPlaying: false,
                        ),

                        RadioCard(
                          title: 'Radio Addokali Mohammad Alalim',
                          isPlaying: false,
                        ),
                  ],
                    ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
