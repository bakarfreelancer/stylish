import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/constants/app_sizes.dart';
import 'package:stylish/core/theme/app_theme.dart';
import 'package:stylish/features/auth/presentation/screens/login_screen.dart';
import 'package:stylish/features/splash/presentation/screens/widgets/icon_input.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final List<String> socialIcons = ['google', 'fb', 'apple'];

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                'Create an \naccount',
                style: Theme.of(
                  context,
                ).textTheme.headlineLarge?.copyWith(fontSize: 36),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: AppSizes.lg),

              IconInput(
                icon: Icons.person,
                hintText: "Username or Email",
                controller: _usernameController,
                obscureText: false,
              ),
              SizedBox(height: AppSizes.sm),

              IconInput(
                icon: Icons.lock,
                hintText: "Password",
                controller: _passwordController,
                obscureText: true,
              ),
              SizedBox(height: AppSizes.sm),

              IconInput(
                icon: Icons.lock,
                hintText: "Confirm Password",
                controller: _confirmPasswordController,
                obscureText: true,
              ),

              SizedBox(height: AppSizes.sm),
              Text.rich(
                TextSpan(
                  style: AppTheme.bodyMediumSecondary,
                  text: "By clicking the ",
                  children: [
                    TextSpan(
                      text: "Register",
                      style: TextStyle(color: AppColors.primary),
                    ),
                    TextSpan(
                      text: ' button, you agree to the terms & conditions',
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppSizes.md),
              FilledButton(onPressed: () {}, child: Text("Create Account")),

              SizedBox(height: AppSizes.xl),

              Text(
                "- OR Continue with -",
                style: AppTheme.bodyMediumSecondary,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: AppSizes.sm),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: socialIcons
                    .map(
                      (icon) => InkWell(
                        onTap: () {},
                        customBorder: const CircleBorder(),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary,
                              width: 1,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 28,
                            backgroundColor: Color(0xFFFCF3F6),
                            child: Image.asset(
                              'assets/images/$icon.png',
                              width: 25,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: AppSizes.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "I Already Have an Account ",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.all(0)),
                    child: Text("Login"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
