import 'package:flutter/material.dart';
import '../models/product_data.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Detail Page"), // [cite: 63]
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        actions: [
          // Tombol favorit dengan logika warna merah (poin 10 pts) [cite: 41]
          IconButton(
            icon: Icon(
              widget.product.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: widget.product.isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: () {
              setState(() {
                // Mengubah status favorit pada objek referensi langsung [cite: 41]
                widget.product.isFavorite = !widget.product.isFavorite;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              widget.product.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.product.name, // [cite: 64]
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        widget.product.rating.toString(), // [cite: 67]
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "IDR ${widget.product.price}", // [cite: 66]
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.product.description, // [cite: 68]
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 20),
                  // Menampilkan kategori produk [cite: 69]
                  Chip(
                    label: Text(widget.product.category),
                    backgroundColor: Colors.blue.shade50,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}