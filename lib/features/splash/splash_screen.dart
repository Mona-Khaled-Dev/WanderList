import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/data/app_data.dart';
import '../../core/widgets/bottom_navbar.dart';
import '../landing/landing_screen.dart';
import '../preferences/travel_preferences_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<double>(
      begin: 0.1,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _controller.forward();

    _goNext();
  }

  /// Shows the logo for a moment, then skips sign-in if the user is
  /// already signed in.
  Future<void> _goNext() async {
    final user = FirebaseAuth.instance.currentUser;
    await Future.wait([
      Future.delayed(const Duration(milliseconds: 2500)),
      if (user != null) AppData.load(),
    ]);
    if (!mounted) return;

    final Widget next = user == null
        ? const LandingScreen()
        : AppData.hasPreferences
            ? const MainNavigationScreen()
            : const TravelPreferencesScreen();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => next),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB3C9D6),

      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.scale(
              scale: _animation.value,
              child: child,
            );
          },
          child: Image.asset(
            'assets/images/logo.png',
            width: 250,
            height: 250,
          ),
        ),
      ),
    );
  }
}