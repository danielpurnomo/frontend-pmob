// Ini struktur item per baju
class OrderItemModel {
  final String name;
  final String image;
  final String size;
  final int price;
  final int qty;

  OrderItemModel({
    required this.name,
    required this.image,
    required this.size,
    required this.price,
    required this.qty,
  });

  // Tambahan mesin penerjemah JSON untuk Item
  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      name: json['name'] ?? '',
      image: json['image'] ?? 'assets/images/placeholder.png',
      size: json['size'] ?? '',
      price: json['price'] ?? 0,
      qty: json['qty'] ?? 1,
    );
  }
}

// Ini struktur utama pesanannya
class OrderModel {
  final String id;
  final String store;
  final String? status; 
  final String? estimasi;
  final List<OrderItemModel> items;

  OrderModel({
    required this.id,
    required this.store,
    this.status,
    this.estimasi,
    required this.items,
  });

  // Tambahan mesin penerjemah JSON untuk Order
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id']?.toString() ?? '',
      store: json['store'] ?? 'Toko Tidak Diketahui',
      status: json['status'],
      estimasi: json['estimasi'],
      items: json['items'] != null
          ? (json['items'] as List).map((i) => OrderItemModel.fromJson(i)).toList()
          : [],
    );
  }
}