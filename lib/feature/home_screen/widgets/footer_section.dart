import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_texts.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.darkBlue,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand name
          const Text(
            AppTexts.appName,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Tagline
          Text(
            AppTexts.footerTagline,
            style: TextStyle(
              color: AppColors.white.withValues(alpha: 0.65),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 28),

          // Email input row
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.white.withValues(alpha: 0.35),
              ),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.8),
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: AppTexts.footerEmailHint,
                      hintStyle: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.45),
                        fontSize: 14,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: AppColors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // Footer links — 2-column grid matching Figma layout
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column 1: Support
              Expanded(
                child: _FooterColumn(
                  title: AppTexts.supportTitle,
                  links: const [
                    AppTexts.helpCentre,
                    AppTexts.accountInfo,
                    AppTexts.about,
                    AppTexts.contactUs,
                  ],
                ),
              ),
              // Column 2: Help and Solution
              Expanded(
                child: _FooterColumn(
                  title: AppTexts.solutionTitle,
                  links: const [
                    AppTexts.talkToSupport,
                    AppTexts.supportDocs,
                    AppTexts.systemStatus,
                    AppTexts.covidResponse,
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Product column (below)
          _FooterColumn(
            title: AppTexts.productTitle,
            links: const [
              AppTexts.update,
              AppTexts.security,
              AppTexts.betaTest,
              AppTexts.pricingProduct,
            ],
          ),
          const SizedBox(height: 36),

          // Divider
          Divider(
            color: AppColors.white.withValues(alpha: 0.2),
            height: 1,
          ),
          const SizedBox(height: 20),

          // Copyright
          Center(
            child: Text(
              AppTexts.footerBottom,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white.withValues(alpha: 0.6),
                fontSize: 12,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterColumn({
    required this.title,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              link,
              style: TextStyle(
                color: AppColors.white.withValues(alpha: 0.6),
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
