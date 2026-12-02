import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/sign_in_screen.dart';
import '../features/home/home_screen.dart';

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WanderList',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home:  HomeScreen(),
    );
  }
}
