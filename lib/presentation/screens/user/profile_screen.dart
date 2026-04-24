import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/presentation/screens/auth/login_screen.dart';
import 'package:ambatysm/presentation/screens/user/home_user_screen.dart';
import 'package:ambatysm/presentation/screens/user/orders_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("PROFIL SAYA",
            style: TextStyle(
                letterSpacing: 2, fontSize: 14, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.grayLight,
              child: Icon(Icons.person, size: 50, color: AppColors.gray),
            ),
            const SizedBox(height: 16),
            const Text("Daniel Purnomo",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("user@ambatysm.com",
                style: TextStyle(color: AppColors.gray)),
            const SizedBox(height: 4),
            // Penambahan tampilan alamat hardcode di bawah email
            const Text(
              "Jl. Dharmawangsa Dalam, Surabaya",
              style: TextStyle(color: AppColors.gray, fontSize: 12),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Menu-menu profil
            ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Alamat Pengiriman'),
              subtitle: const Text(
                  "Jl. Dharmawangsa Dalam, Surabaya"), // Alamat hardcode
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {}, // TODO: Implementasi navigasi ke manajemen alamat
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Pengaturan'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
            const Divider(),

            const SizedBox(height: 40),
            // Tombol Logout
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentRed,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
                  );
                },
                child: const Text("LOGOUT",
                    style:
                        TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: AppColors.dark,
        unselectedItemColor: AppColors.grayLight,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => const OrdersScreen()));
          } else if (index == 1) {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => const HomeUserScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined), label: 'Pesanan'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}