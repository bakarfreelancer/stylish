import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/theme/app_theme.dart';
import 'package:stylish/features/onboarding/presentation/screens/onboarding_screen_3.dart';
import 'package:stylish/features/onboarding/presentation/widgets/slider_navigations.dart';

class OnboardingScreenTwo extends StatelessWidget {
  const OnboardingScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text.rich(
              TextSpan(
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                text: '2',
                children: [
                  TextSpan(
                    text: '/3',
                    style: TextStyle(color: AppColors.body),
                  ),
                ],
              ),
            ),
            Text(
              "Skip",
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            Image.asset('assets/images/onboarding-2.png', width: 300),
            Text(
              "Make Payment",
              style: Theme.of(context).textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
            Text(
              "Enjoy a seamless and secure payment experience. With multiple payment options and a user-friendly interface, you can easily complete your purchases and have your stylish finds delivered to your doorstep.",
              style: AppTheme.bodyMediumSecondary,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                SliderInActiveDot(),
                SliderActiveDot(),
                SliderInActiveDot(),
              ],
            ),
            Spacer(),
            TextButton(
              onPressed: () => {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => OnboardingScreenThree()),
                ),
              },
              child: Text(
                "Next",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
