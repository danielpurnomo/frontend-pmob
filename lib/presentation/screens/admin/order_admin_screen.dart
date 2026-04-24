import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/models/order_model.dart';
import 'package:ambatysm/data/services/order_service.dart';

class OrderAdminScreen extends StatefulWidget {
  const OrderAdminScreen({super.key});

  @override
  State<OrderAdminScreen> createState() => _OrderAdminScreenState();
}

class _OrderAdminScreenState extends State<OrderAdminScreen> {
  late Future<List<OrderModel>> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  void _loadOrders() {
    setState(() {
      _ordersFuture = OrderService.fetchOrders();
    });
  }

  void _changeStatus(String id, String currentStatus) async {
    String? newStatus = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text("Ubah Status Pesanan"),
        children: ["menunggu", "dikemas", "dikirim", "selesai", "dibatalkan"]
            .map((s) => SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, s),
                  child: Text(s.toUpperCase()),
                ))
            .toList(),
      ),
    );

    if (newStatus != null && newStatus != currentStatus) {
      bool ok = await OrderService.updateOrderStatus(id, newStatus);
      if (ok) _loadOrders();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("KELOLA PESANAN", 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.accentRed)),
        centerTitle: true,
      ),
      body: FutureBuilder<List<OrderModel>>(
        future: _ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final orders = snapshot.data ?? [];
          if (orders.isEmpty) return const Center(child: Text("Tidak ada pesanan"));

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: order.status == 'selesai' ? Colors.green : Colors.orange,
                              borderRadius: BorderRadius.circular(4)
                            ),
                            child: Text(
                              (order.status ?? 'N/A').toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      ...order.items.map((item) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Image.asset(item.image, width: 40, errorBuilder: (c,e,s) => const Icon(Icons.image)),
                        title: Text(item.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        subtitle: Text("Size: ${item.size} x${item.qty}"),
                      )),
                      const Divider(),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _changeStatus(order.id, order.status ?? ''),
                          icon: const Icon(Icons.edit_note, size: 18),
                          label: const Text("UBAH STATUS PESANAN"),
                          style: OutlinedButton.styleFrom(foregroundColor: AppColors.dark),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}