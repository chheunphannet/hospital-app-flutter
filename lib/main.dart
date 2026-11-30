import 'package:flutter/material.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
import 'package:hospital_app/common/widgets/app_back_button.dart';
import 'package:hospital_app/common/widgets/primary_button.dart';
import 'package:hospital_app/common/widgets/social_auth_button.dart';
import 'package:hospital_app/features/auth/presentation/widget/auth_form_field.dart';
import 'package:hospital_app/features/auth/presentation/widget/requirements_list.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: PrimaryButton(
                label: 'Sign Up',
                onPressed: () {
                  debugPrint('Sign Up button tapping');
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: SocialAuthButton(
                label: 'Continue with google',
                onPressed: () {
                  debugPrint('Google button tapped');
                },
              ),
            ),
            AppBackButton(
              onPressed: () {
                debugPrint('Back button is tapping');
              },
            ),
            Padding(
              padding: const EdgeInsetsGeometry.symmetric(
                horizontal: 12,
                vertical: 16,
              ),
              child: const AuthFormField(
                label: 'EMAIL',
                hintText: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 16,
                horizontal: 12,
              ),
              child: const RequirementsList(password: 'Abdt'),
            ),
          ],
        ),
      ),
    );
  }
}
