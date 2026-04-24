import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/models/product_model.dart';
import 'package:ambatysm/data/services/product_service.dart';
import 'package:ambatysm/presentation/widgets/product_card.dart';
import 'package:ambatysm/presentation/screens/admin/product_form_screen.dart';
import 'package:ambatysm/presentation/screens/admin/order_admin_screen.dart';
import 'package:ambatysm/presentation/screens/auth/login_screen.dart';

class HomeAdminScreen extends StatefulWidget {
  const HomeAdminScreen({super.key});
  @override
  State<HomeAdminScreen> createState() => _HomeAdminScreenState();
}

class _HomeAdminScreenState extends State<HomeAdminScreen> {
  late Future<List<ProductModel>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _productsFuture = ProductService.fetchProducts();
    });
  }

  void _delete(int id) async {
    bool ok = await ProductService.deleteProduct(id);
    if (ok) _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AMBATYSM ADMIN", 
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.accentRed)),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (_) => const LoginScreen()), 
                (route) => false
              );
            }, 
            icon: const Icon(Icons.logout, color: AppColors.accentRed)
          )
        ],
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
          
          final products = snapshot.data ?? [];

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total: ${products.length} Produk", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final refresh = await Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductFormScreen()));
                        if (refresh == true) _loadData();
                      },
                      icon: const Icon(Icons.add, color: Colors.white),
                      label: const Text("TAMBAH", style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentRed),
                    )
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, 
                    childAspectRatio: 0.65, 
                    crossAxisSpacing: 10, 
                    mainAxisSpacing: 10
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: products[index],
                      isAdmin: true,
                      onTap: () {},
                      onEdit: () async {
                        final refresh = await Navigator.push(context, MaterialPageRoute(builder: (_) => ProductFormScreen(product: products[index])));
                        if (refresh == true) _loadData();
                      },
                      onDelete: () => _delete(products[index].id),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.accentRed,
        onTap: (idx) {
          if (idx == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderAdminScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: "Produk"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_basket), label: "Pesanan"),
        ],
      ),
    );
  }
}