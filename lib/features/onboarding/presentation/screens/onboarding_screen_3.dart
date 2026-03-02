import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/theme/app_theme.dart';
import 'package:stylish/features/auth/presentation/screens/login_screen.dart';
import 'package:stylish/features/onboarding/presentation/widgets/slider_navigations.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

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
                text: '3',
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
            Image.asset('assets/images/onboarding-3.png', width: 300),
            Text(
              "Get Your Order",
              style: Theme.of(context).textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
            Text(
              "Receive your stylish products in a timely and secure manner. Our efficient delivery system ensures that your purchases arrive quickly and safely at your doorstep.",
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
                SliderInActiveDot(),
                SliderActiveDot(),
              ],
            ),
            Spacer(),
            TextButton(
              onPressed: () => {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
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
