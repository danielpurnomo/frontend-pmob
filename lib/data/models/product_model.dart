class ProductModel {
  final int id;
  final String name;
  final int price;
  final Map<String, int> stockPerSize; 
  final String image;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stockPerSize,
    required this.image,
  });

  // HELPER: Agar kode lama yang manggil .sizes tetap jalan
  List<String> get sizes => stockPerSize.keys.toList();

  // HELPER: Untuk dapet total stok semua ukuran
  int get totalStock => stockPerSize.values.fold(0, (sum, val) => sum + val);

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    Map<String, int> stockMap = {};
    if (json['stocks'] != null) {
      (json['stocks'] as Map<String, dynamic>).forEach((key, value) {
        stockMap[key] = value is int ? value : int.parse(value.toString());
      });
    } else {
      // Default kalau data dari API kosong
      stockMap = {"S": 0, "M": 0, "L": 0};
    }

    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      stockPerSize: stockMap,
      image: json['image'] ?? 'assets/images/placeholder.png',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'stocks': stockPerSize,
    'image': image,
  };
}