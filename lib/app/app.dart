import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/splash/splash_screen.dart';
import '../features/auth/sign_in_screen.dart';
import '../features/home/home_screen.dart';
import '/features/profile/profile_screen.dart';
import '/features/explore/explore_screen.dart';
import '../core/widgets/bottom_navbar.dart';

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WanderList',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home:  SplashScreen(),
    );
  }
}
