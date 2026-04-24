import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/services/auth_service.dart';
import 'package:ambatysm/presentation/screens/auth/login_screen.dart';
import 'package:ambatysm/presentation/screens/admin/home_admin_screen.dart';
import 'package:ambatysm/presentation/screens/user/home_user_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  _navigateToNext() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    if (AuthService.isLoggedIn) {
      if (AuthService.isAdmin) {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const HomeAdminScreen()));
      } else {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const HomeUserScreen()));
      }
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Menggunakan gambar produk utama sebagai identitas brand di splash
            Image.asset(
              'assets/images/amba.jpeg',
              width: 180,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.shopping_bag, size: 100, color: AppColors.dark),
            ),
            const SizedBox(height: 20),
            const Text("AMBATYSM",
                style: TextStyle(
                    fontFamily: 'Italiana',
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4)),
          ],
        ),
      ),
    );
  }
}