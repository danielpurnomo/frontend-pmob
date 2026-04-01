import 'package:ambatysm/data/models/order_model.dart';

class OrderService {
  // Fungsi ini nanti tinggal diganti pakai http.get ke Laravel
  static Future<List<OrderModel>> fetchOrders() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulasi loading internet

    // Data Mocking (TIDAK ADA HARDCODE DI UI, SEMUA BACA DARI SINI)
    List<Map<String, dynamic>> mockJson = [
      {
        "id": "AMB-20260312-001",
        "store": "Ambatysm Official",
        "status": "dikemas",
        "estimasi": "14 Mar 2026",
        "items": [
          {
            "name": "KEMEJA PUTIH BASIC",
            "size": "M",
            "price": 199000,
            "qty": 1,
            "image": "https://via.placeholder.com/150"
          }
        ]
      },
      {
        "id": "AMB-20260301-088",
        "store": "Ambatysm Official",
        "status": "selesai",
        "estimasi": null,
        "items": [
          {
            "name": "JAKET DENIM VINTAGE",
            "size": "L",
            "price": 299000,
            "qty": 1,
            "image": "https://via.placeholder.com/150"
          },
          {
            "name": "KAOS HITAM OVERSIZE",
            "size": "XL",
            "price": 149000,
            "qty": 2,
            "image": "https://via.placeholder.com/150"
          }
        ]
      }
    ];

    return mockJson.map((data) => OrderModel.fromJson(data)).toList();
  }
}