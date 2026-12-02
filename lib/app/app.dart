import 'package:flutter/material.dart';
import '/core/theme/app_theme.dart';
import 'package:wanderlist/features/profile/profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'WanderList',

      theme: appTheme,

      //home: const Screen(),
    );
  }
}