import 'package:flutter/material.dart';

// Model untuk data User (Sekarang ketambahan properti 'role')
class UserModel {
  final String name;
  final String email;
  final String phone;
  final String address;
  final String role; // Kunci pemisah antara 'admin' dan 'user'

  UserModel({
    required this.name, 
    required this.email, 
    required this.phone, 
    required this.address,
    required this.role,
  });
}

class AuthService {
  // Variabel untuk menyimpan siapa yang lagi login
  static UserModel? currentUser;

  // Cek apakah ada yang login
  static bool get isLoggedIn => currentUser != null;
  
  // Cek apakah yang login adalah admin
  static bool get isAdmin => currentUser?.role == 'admin';

  // Fungsi Login BOHONGAN
  static Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulasi loading server
    
    // 1. Validasi Akun ADMIN (Baru)
    if (email == 'admin@ambatysm.com' && password == 'admin123') {
      currentUser = UserModel(
        name: "Ambatysm Official",
        email: email,
        phone: "08111222333",
        address: "Surabaya",
        role: "admin", // Role diset sebagai admin
      );
      return true;
    }

    // 2. Validasi Akun USER (Bunga Amba kesayanganmu)
    if (email == 'bungamba@example.com' && password == 'SAYASUKAAMBA') {
      currentUser = UserModel(
        name: "Bunga Amba",
        email: email,
        phone: "081234567890",
        address: "Jl. Dharmawangsa Dalam, Surabaya",
        role: "user", // Role diset sebagai user biasa
      );
      return true; // Sukses login
    }
    
    return false; // Gagal login
  }

  // Fungsi Logout
  static void logout() {
    currentUser = null;
  }
}