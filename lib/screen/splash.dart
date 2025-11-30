import 'dart:async';

import 'package:flutter/material.dart';
import 'package:prak_pm/auth/auth_wrapper.dart';
import 'package:prak_pm/auth/login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void _navigateToNextScreen() {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => AuthWrapper()
    )
  );
  }

  @override
  void initState()
  {
    super.initState();

    Timer(
      Duration(microseconds: 2500),
      _navigateToNextScreen
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/images/ornament-top.png'),
            Image.asset('assets/images/logo.png'),
            Image.asset('assets/images/ornament-bottom.png')
          ],
        )
    );
  }
}