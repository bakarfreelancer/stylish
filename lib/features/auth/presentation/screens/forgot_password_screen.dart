import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/constants/app_sizes.dart';
import 'package:stylish/core/theme/app_theme.dart';
import 'package:stylish/features/auth/presentation/screens/login_screen.dart';
import 'package:stylish/features/auth/presentation/screens/signup_screen.dart';
import 'package:stylish/features/splash/presentation/screens/widgets/icon_input.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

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
                "Forgot \nPassword?",
                style: Theme.of(
                  context,
                ).textTheme.headlineLarge?.copyWith(fontSize: 36),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: AppSizes.lg),
              IconInput(
                icon: Icons.mail,
                hintText: "Enter your email address",
                controller: _emailController,
                obscureText: false,
              ),
              SizedBox(height: AppSizes.sm),
              Text(
                "* We will send you a message to set or reset your new password",
              ),
              SizedBox(height: AppSizes.lg),

              FilledButton(onPressed: () {}, child: Text("Submit")),
              SizedBox(height: AppSizes.sm),
              TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                ),
                child: Text("Back to Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
