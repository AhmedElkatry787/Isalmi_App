

import 'package:flutter/material.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';

class RadioCard extends StatelessWidget {
  final String title;
  final bool isPlaying;

  const RadioCard({
    super.key,
    required this.title,
    required this.isPlaying,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 133,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Assets.images.bottomDecorationImg.image(),
          Column(
            children: [
              const SizedBox(height: 15),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    size: 44,
                    color: Colors.black,
                  ),
                  const SizedBox(width: 25),
                  Icon(
                    isPlaying
                        ? Icons.volume_off
                        : Icons.volume_up,
                    size: 30,
                    color: Colors.black,
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ],
      ),
    );
  }
}