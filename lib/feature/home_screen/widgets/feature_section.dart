import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_texts.dart';
import '../../../core/utils/app_images.dart';

class FeatureSection extends StatelessWidget {
  const FeatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _FeatureItem(
          title: AppTexts.feature1Title,
          subtitle: AppTexts.feature1Subtitle,
          imagePath: AppImages.myTaskImage,
        ),
        _FeatureItem(
          title: AppTexts.feature2Title,
          subtitle: AppTexts.feature2Subtitle,
          imagePath: AppImages.progressImage,
        ),
        _FeatureItem(
          title: AppTexts.feature3Title,
          subtitle: AppTexts.feature3Subtitle,
          imagePath: AppImages.scheduleImage,
        ),
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;

  const _FeatureItem({
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            title,
            style: const TextStyle(
              color: AppColors.darkBlue,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 14),

          // Subtitle
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.greyText,
              fontSize: 14,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 24),

          // Learn More Button — filled blue pill
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: AppColors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              elevation: 0,
            ),
            child: const Text(
              AppTexts.learnMore,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Phone mockup image — centered with light grey bg card
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FF),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.only(top: 16, left: 12, right: 12),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.asset(
                  imagePath,
                  width: MediaQuery.of(context).size.width * 0.72,
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Bottom divider
          const Divider(color: Color(0xFFE5E7EB), height: 1),
        ],
      ),
    );
  }
}
