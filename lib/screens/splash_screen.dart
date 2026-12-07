import 'dart:async';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/meta_logo.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Icon(
                  Icons.facebook,
                  color: AppColors.blue,
                  size: 120,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: MetaLogo(),
            ),
          ],
        ),
      ),
    );
  }
}