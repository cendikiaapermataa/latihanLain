import 'package:flutter/material.dart';
import '../models/product_data.dart';
import 'product_detail_page.dart';
import 'login_page.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products List Page"), // [cite: 52]
        backgroundColor: const Color(
          0xFF0D47A1,
        ), // Biru Tua sesuai soal [cite: 46]
        foregroundColor: Colors.white,
        actions: [
          // Tombol logout dengan Pop-up Konfirmasi
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Menampilkan Dialog Konfirmasi Logout
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Apakah Anda yakin ingin keluar?"),
                  actions: [
                    // Pilihan: Batal (Tutup Dialog)
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Batal"),
                    ),
                    // Pilihan: Ya (Keluar ke Login Page)
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); // Tutup dialog dulu
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Ya",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: listProduct.length,
        itemBuilder: (context, index) {
          final product = listProduct[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar Produk [cite: 37]
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  child: Image.asset(
                    product.image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                          height: 200,
                          child: Center(
                            child: Icon(Icons.broken_image, size: 50),
                          ),
                        ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nama di kiri, Rating di kanan [cite: 37, 53, 54]
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Rating: ${product.rating}",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      // Harga Produk [cite: 37, 55]
                      Text(
                        "IDR ${product.price}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                      // Tombol More di pojok kanan bawah [cite: 56]
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D47A1),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ProductDetailPage(product: product),
                              ),
                            );
                          },
                          child: const Text("More"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
