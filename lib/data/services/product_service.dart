import 'package:ambatysm/data/models/product_model.dart';

class ProductService {
  static Future<List<ProductModel>> fetchProducts() async {
    // Simulasi loading internet sebentar (1 detik)
    await Future.delayed(const Duration(seconds: 1)); 

    // DATA MOCKING (Data bohongan agar Frontend bisa tampil dulu)
    List<Map<String, dynamic>> mockJson = [
      {
        "id": 1,
        "name": "KEMEJA PUTIH BASIC",
        "price": 150000,
        "stocks": {"S": 5, "M": 10, "L": 2},
        "image": "assets/images/kemeja putih.png" 
      },
      {
        "id": 2,
        "name": "CELANA DENIM ",
        "price": 300000,
        "stocks": {"M": 8, "L": 4, "XL": 2},
        "image": "assets/images/celana denim.png"
      },
      {
        "id": 3,
        "name": "CELANA PENDEK HITAM ",
        "price": 300000,
        "stocks": {"M": 8, "L": 4, "XL": 2},
        "image": "assets/images/celana pendek hitam.png"
      },
      {
        "id": 4,
        "name": "HOODIE HITAM ",
        "price": 300000,
        "stocks": {"M": 8, "L": 4, "XL": 2},
        "image": "assets/images/hoodie hitam.png"
      },
      {
        "id": 5,
        "name": "OVERSIZED T-SHIRT ",
        "price": 300000,
        "stocks": {"M": 8, "L": 4, "XL": 2},
        "image": "assets/images/oversizetee.png"
      },
      {
        "id": 6,
        "name": "LIGHT CREAM ANKLE PANTS",
        "price": 125000,
        "stocks": {"S": 20, "M": 15, "L": 10},  
        "image": "assets/images/anklep.png"
      }
    ];

    return mockJson.map((json) => ProductModel.fromJson(json)).toList();
  }

  // Fungsi lain (Add/Edit/Delete) dikosongkan dulu atau return true agar tidak error
  static Future<bool> addProduct(ProductModel p) async => true;
  static Future<bool> updateProduct(int id, ProductModel p) async => true;
  static Future<bool> deleteProduct(int id) async => true;
}