import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/models/product_model.dart';

// ==========================================
// 1. MODEL & SERVICE (LOGIKA KERANJANG)
// ==========================================
class CartItem {
  final ProductModel product;
  int qty;
  final String size;

  CartItem({required this.product, this.qty = 1, required this.size});
}

class CartService {
  static List<CartItem> items = [];

  static void addToCart(ProductModel product, String size) {
    int index = items.indexWhere((i) => i.product.id == product.id && i.size == size);
    if (index != -1) {
      items[index].qty++;
    } else {
      items.add(CartItem(product: product, size: size));
    }
  }

  // Fungsi baru: Tambah Quantity
  static void incrementQty(int index) {
    items[index].qty++;
  }

  // Fungsi baru: Kurang Quantity
  static void decrementQty(int index) {
    if (items[index].qty > 1) {
      items[index].qty--;
    } else {
      items.removeAt(index); // Kalau sisa 1 dikurangin, hapus barangnya
    }
  }

  static double get totalPrice {
    return items.fold(0.0, (sum, item) => sum + (item.product.price * item.qty));
  }

  static void clearCart() {
    items.clear();
  }
}

// ==========================================
// 2. SCREEN (TAMPILAN UI)
// ==========================================
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("KERANJANG BELANJA", 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.5)),
        centerTitle: true,
      ),
      body: CartService.items.isEmpty
          ? _buildEmptyState()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: CartService.items.length,
                    padding: const EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      final item = CartService.items[index];
                      return _buildCartCard(item, index);
                    },
                  ),
                ),
                _buildCheckoutBar(),
              ],
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 60, color: AppColors.gray.withOpacity(0.5)),
          const SizedBox(height: 16),
          const Text("Wah, keranjangmu masih kosong bos!", style: TextStyle(color: AppColors.gray)),
        ],
      ),
    );
  }

  Widget _buildCartCard(CartItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Gambar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(item.product.image, width: 70, height: 70, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text("Ukuran: ${item.size}", style: const TextStyle(color: AppColors.gray, fontSize: 11)),
                const SizedBox(height: 8),
                Text("Rp ${item.product.price}", style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          // CONTROLLER (+) dan (-)
          Row(
            children: [
              _buildQtyBtn(Icons.remove, () {
                setState(() => CartService.decrementQty(index));
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text("${item.qty}", style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              _buildQtyBtn(Icons.add, () {
                setState(() => CartService.incrementQty(index));
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: AppColors.dark),
      ),
    );
  }

  Widget _buildCheckoutBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("TOTAL HARGA", style: TextStyle(color: AppColors.gray, fontWeight: FontWeight.bold, fontSize: 11)),
              Text("Rp ${CartService.totalPrice.toInt()}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.dark,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                setState(() => CartService.clearCart());
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Checkout Berhasil!")));
              },
              child: const Text("PROSES CHECKOUT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}