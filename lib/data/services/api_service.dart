import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Ganti IP ini sesuai dengan IP laptop/server Laravel kamu
  static const String baseUrl = "http://10.0.2.2:8000/api"; 

  // Header standar untuk kirim/terima JSON
  static Map<String, String> _headers() => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Fungsi GET universal
  static Future<http.Response> get(String endpoint) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/$endpoint"),
        headers: _headers(),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Fungsi POST universal (untuk Login/Register/Checkout)
  static Future<http.Response> post(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/$endpoint"),
        headers: _headers(),
        body: jsonEncode(data),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}