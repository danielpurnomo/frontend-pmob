import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/data/models/product_model.dart';
import 'package:ambatysm/data/services/product_service.dart';

class ProductFormScreen extends StatefulWidget {
  final ProductModel? product; // Jika null, berarti Tambah. Jika ada, berarti Edit.

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  
  // Default stok per ukuran
  Map<String, int> _stocks = {"S": 0, "M": 0, "L": 0, "XL": 0};

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product?.name ?? '');
    _priceController = TextEditingController(text: widget.product?.price.toString() ?? '');
    if (widget.product != null) {
      _stocks = Map.from(widget.product!.stockPerSize);
    }
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final newProduct = ProductModel(
        id: widget.product?.id ?? 0,
        name: _nameController.text,
        price: int.parse(_priceController.text),
        stockPerSize: _stocks,
        image: widget.product?.image ?? 'assets/images/landpage.png',
      );

      bool success;
      if (widget.product == null) {
        success = await ProductService.addProduct(newProduct);
      } else {
        success = await ProductService.updateProduct(widget.product!.id, newProduct);
      }

      if (success && mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? "TAMBAH PRODUK" : "EDIT PRODUK")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Nama Produk", border: OutlineInputBorder()),
              validator: (v) => v!.isEmpty ? "Nama wajib diisi" : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Harga (Rp)", border: OutlineInputBorder()),
              validator: (v) => v!.isEmpty ? "Harga wajib diisi" : null,
            ),
            const SizedBox(height: 24),
            const Text("PENGATURAN STOK PER UKURAN", style: TextStyle(fontWeight: FontWeight.bold)),
            const Divider(),
            ..._stocks.keys.map((size) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Expanded(flex: 1, child: Text("Size $size")),
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      initialValue: _stocks[size].toString(),
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 10), border: OutlineInputBorder()),
                      onChanged: (val) => _stocks[size] = int.tryParse(val) ?? 0,
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.dark, padding: const EdgeInsets.symmetric(vertical: 16)),
              onPressed: _save,
              child: const Text("SIMPAN PRODUK", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}