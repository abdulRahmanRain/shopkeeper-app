import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shopkeeper/config/routes.dart';
import 'package:shopkeeper/utils/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Constants.gradientContainer(width: double.infinity, height: double.infinity, colors: [Color(0xFFFFA500),Color(0xFFFF7F50)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      child:Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset('assets/logo/appLogo.png'),
            )
          ],
        ),
      ))
    );
  }
}
