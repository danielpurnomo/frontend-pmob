import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/services/order_service.dart';
import 'package:ambatysm/presentation/screens/user/home_user_screen.dart';
import 'package:ambatysm/presentation/screens/user/profile_screen.dart';
import 'package:ambatysm/data/models/order_model.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late Future<List<OrderModel>> _futureOrders;

  @override
  void initState() {
    super.initState();
    _futureOrders = OrderService.fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text("PESANAN SAYA", style: TextStyle(letterSpacing: 2, fontSize: 14, fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: AppColors.dark,
            unselectedLabelColor: AppColors.gray,
            indicatorColor: AppColors.dark,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'B612'),
            tabs: [
              Tab(text: "Diproses"),
              Tab(text: "Riwayat"),
            ],
          ),
        ),
        body: FutureBuilder<List<OrderModel>>(
          future: _futureOrders,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: AppColors.dark));
            } else if (snapshot.hasError) {
              return Center(child: Text("Gagal memuat pesanan: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Belum ada pesanan."));
            }

            final allOrders = snapshot.data!;
            
            // FIX ERROR: Kasih default string kosong (?? '') kalau statusnya ternyata null dari backend
            final activeOrders = allOrders.where((o) => 
                (o.status ?? '') != 'selesai' && (o.status ?? '') != 'dibatalkan').toList();
            final historyOrders = allOrders.where((o) => 
                (o.status ?? '') == 'selesai' || (o.status ?? '') == 'dibatalkan').toList();

            return TabBarView(
              children: [
                _buildOrderList(activeOrders, "Tidak ada pesanan yang sedang diproses."),
                _buildOrderList(historyOrders, "Belum ada riwayat pesanan."),
              ],
            );
          },
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          selectedItemColor: AppColors.dark,
          unselectedItemColor: AppColors.grayLight,
          onTap: (index) {
            if (index == 1) {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeUserScreen()));
            } else if (index == 2) {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Pesanan'),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
          ],
        ),
      ),
    );
  }

  // Komponen pembangun list yang dinamis
  Widget _buildOrderList(List<OrderModel> orders, String emptyMessage) {
    if (orders.isEmpty) {
      return Center(child: Text(emptyMessage, style: const TextStyle(color: AppColors.gray)));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        
        // Asumsi items nggak mungkin null. Kalau mau aman banget, bisa diganti jadi: (order.items ?? []).fold(...)
        int total = order.items.fold(0, (sum, item) => sum + (item.price * item.qty));

        return Card(
          color: AppColors.white,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: const BorderSide(color: AppColors.border)),
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.storefront, size: 16, color: AppColors.gray),
                        const SizedBox(width: 8),
                        Text(order.store, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                    Text(
                      // FIX ERROR: status can't be unconditionally accessed
                      (order.status ?? 'Menunggu').toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: order.status == 'selesai' ? AppColors.successGreen : AppColors.accentRed,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24, color: AppColors.border),
                
                ...order.items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.asset(item.image, width: 50, height: 60, fit: BoxFit.cover, errorBuilder: (c,e,s) => Container(width: 50, height: 60, color: AppColors.grayLight)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            const SizedBox(height: 4),
                            Text("Size: ${item.size}", style: const TextStyle(color: AppColors.gray, fontSize: 11)),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(formatRupiah(item.price), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                Text("x${item.qty}", style: const TextStyle(color: AppColors.gray, fontSize: 12)),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )),
                const Divider(height: 24, color: AppColors.border),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order.estimasi != null ? "Estimasi: ${order.estimasi}" : "", style: const TextStyle(color: AppColors.gray, fontSize: 11)),
                    Row(
                      children: [
                        const Text("Total: ", style: TextStyle(color: AppColors.dark, fontSize: 12)),
                        Text(formatRupiah(total), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}