import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/models/product_model.dart';
import 'package:ambatysm/data/services/product_service.dart';
import 'package:ambatysm/presentation/screens/user/cart_screen.dart';
import 'package:ambatysm/presentation/screens/user/detail_screen.dart';
import 'package:ambatysm/presentation/screens/user/orders_screen.dart';
import 'package:ambatysm/presentation/screens/user/profile_screen.dart';
import 'package:ambatysm/presentation/widgets/product_card.dart';

class HomeUserScreen extends StatefulWidget {
  const HomeUserScreen({super.key});

  @override
  State<HomeUserScreen> createState() => _HomeUserScreenState();
}

class _HomeUserScreenState extends State<HomeUserScreen> {
  late Future<List<ProductModel>> _futureProducts;

  @override
  void initState() {
    super.initState();
    // Memanggil data dari service (yang sekarang isinya data dummy)
    _futureProducts = ProductService.fetchProducts();
  }

  Future<void> _onRefresh() async {
    setState(() {
      _futureProducts = ProductService.fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "AMBATYSM", 
          style: TextStyle(fontFamily: 'Italiana', fontWeight: FontWeight.bold, letterSpacing: 3)
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: AppColors.dark),
            onPressed: () => Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => const CartScreen())
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppColors.dark,
        child: FutureBuilder<List<ProductModel>>(
          future: _futureProducts,
          builder: (context, snapshot) {
            // Tampilan saat loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: AppColors.dark));
            } 
            
            // Tampilan saat error
            else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, size: 50, color: AppColors.grayLight),
                    const SizedBox(height: 16),
                    Text("Gagal memuat produk: ${snapshot.error}", textAlign: TextAlign.center),
                    TextButton(onPressed: _onRefresh, child: const Text("Coba Lagi"))
                  ],
                ),
              );
            }

            final products = snapshot.data ?? [];

            // Grid Produk
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                childAspectRatio: 0.62, 
                crossAxisSpacing: 12, 
                mainAxisSpacing: 12
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                  isAdmin: false,
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => DetailScreen(product: products[index]))
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // Beranda aktif
        selectedItemColor: AppColors.dark,
        unselectedItemColor: AppColors.grayLight,
        onTap: (idx) {
          if (idx == 0) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OrdersScreen()));
          if (idx == 2) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: "Pesanan"),
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profil"),
        ],
      ),
    );
  }
}