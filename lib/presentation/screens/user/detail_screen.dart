import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/models/product_model.dart';
import 'package:ambatysm/presentation/screens/user/cart_screen.dart';

class DetailScreen extends StatefulWidget {
  final ProductModel product;
  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String? selectedSize; // Variabel buat nyimpen size yang dipilih

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.product.name.toUpperCase(), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            Image.asset(widget.product.image, width: double.infinity, height: 400, fit: BoxFit.cover),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Rp ${widget.product.price}", style: const TextStyle(fontSize: 20, color: AppColors.gray)),
                  const SizedBox(height: 30),
                  
                  const Text("PILIH UKURAN", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  const SizedBox(height: 15),
                  
                  // LIST UKURAN DARI MODEL
                  Wrap(
                    spacing: 12,
                    children: widget.product.sizes.map((size) {
                      bool isSelected = selectedSize == size;
                      return ChoiceChip(
                        label: Text(size),
                        selected: isSelected,
                        selectedColor: AppColors.dark,
                        labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.dark),
                        onSelected: (bool selected) {
                          setState(() {
                            selectedSize = selected ? size : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 30),
                  const Text("DESKRIPSI", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  const SizedBox(height: 10),
                  const Text(
                    "Produk original dari AMBATYSM. Bahan berkualitas tinggi, nyaman dipakai untuk harian maupun acara formal.",
                    style: TextStyle(color: AppColors.gray, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      
      // TOMBOL ADD TO CART
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dark,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              if (selectedSize == null) {
                // Kalau belum pilih size, munculin peringatan
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Woi! Pilih ukuran dulu bos!"), backgroundColor: Colors.red),
                );
                return;
              }

              // Panggil fungsi addToCart dengan size yang dipilih
              CartService.addToCart(widget.product, selectedSize!);
              
              // Langsung pindah ke keranjang
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
            },
            child: const Text("TAMBAH KE KERANJANG", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}