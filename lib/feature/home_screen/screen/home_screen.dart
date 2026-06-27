import 'package:flutter/material.dart';
import '../widgets/hero_section.dart';
import '../widgets/feature_section.dart';
import '../widgets/footer_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            FeatureSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}
