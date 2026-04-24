import 'package:ambatysm/data/models/order_model.dart';

class OrderService {
  // Simulasi database lokal untuk menyimpan status yang diubah (hardcoded)
  static List<Map<String, dynamic>> mockJson = [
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
          "image": "assets/images/kemeja_putih.png"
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
          "image": "assets/images/jaket_denim.png"
        }
      ]
    }
  ];

  static Future<List<OrderModel>> fetchOrders() async {
    await Future.delayed(const Duration(seconds: 1)); 
    return mockJson.map((data) => OrderModel.fromJson(data)).toList();
  }

  // Fungsi baru untuk Admin mengubah status
  static Future<bool> updateOrderStatus(String orderId, String newStatus) async {
    await Future.delayed(const Duration(milliseconds: 500));
    int index = mockJson.indexWhere((o) => o['id'] == orderId);
    if (index != -1) {
      mockJson[index]['status'] = newStatus;
      return true;
    }
    return false;
  }
}