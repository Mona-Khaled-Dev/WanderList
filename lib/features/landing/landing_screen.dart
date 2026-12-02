
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../auth/sign_in_screen.dart';
import '../auth/register_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenHeight = constraints.maxHeight;
          final screenWidth = constraints.maxWidth;

          return Stack(
            fit: StackFit.expand,
            children: [

              // Background image
              Image.asset(
                'assets/images/landing_background.png',
                fit: BoxFit.cover,
              ),

              // Logo and buttons
              SafeArea(
                child: Column(
                  children: [

                    // LOGO
                    SizedBox(
                      height: screenHeight * 0.6,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Image.asset(
                            'assets/images/logo.png',
                            width: screenWidth * 1.1,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),

                    // SIGN IN BUTTON
                    SizedBox(
                      width: screenWidth * 0.82,
                      height: 65,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignInScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.soot,
                          foregroundColor: AppColors.ivory,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Sign in',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // CREATE ACCOUNT BUTTON
                    SizedBox(
                      width: screenWidth * 0.82,
                      height: 65,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.ivory,
                          side: const BorderSide(
                            color: AppColors.soot,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Create an account',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
