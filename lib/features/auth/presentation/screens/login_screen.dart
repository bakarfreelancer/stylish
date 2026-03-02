import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/constants/app_sizes.dart';
import 'package:stylish/core/theme/app_theme.dart';
import 'package:stylish/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:stylish/features/auth/presentation/screens/signup_screen.dart';
import 'package:stylish/features/splash/presentation/screens/widgets/icon_input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<StatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<String> socialIcons = ['google', 'fb', 'apple'];

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                "Welcome \nBack!",
                style: Theme.of(
                  context,
                ).textTheme.headlineLarge?.copyWith(fontSize: 36),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: AppSizes.lg),
              IconInput(
                icon: Icons.person,
                hintText: "Username or Email",
                controller: _emailController,
                obscureText: false,
              ),
              SizedBox(height: AppSizes.sm),
              IconInput(
                icon: Icons.lock,
                hintText: "Passowrd",
                controller: _passwordController,
                obscureText: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => ForgotPasswordScreen()),
                  ),
                  child: Text("Forgot Password?"),
                ),
              ),

              SizedBox(height: AppSizes.lg),

              FilledButton(onPressed: () {}, child: Text("Login")),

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
                    "Create An Account ",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => SignUpScreen()),
                      );
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.all(0)),
                    child: Text("Sign Up"),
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
