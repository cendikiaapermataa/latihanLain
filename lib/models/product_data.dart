class Product {
  final String name;
  final String image;
  final int price;
  final double rating;
  final String description;
  final String category;
  bool isFavorite; // Untuk fitur favorit (Halaman 2 Soal)

  Product({
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.description,
    required this.category,
    this.isFavorite = false,
  });
}

// List Data Produk (Gunakan data dari Link Asset di soal)
List<Product> listProduct = [
  Product(
    name: "Wireless Mouse",
    image: "assets/mouse.jpg", // Sesuaikan nama file di folder assets
    price: 150000,
    rating: 4.5,
    description: "Wireless mouse ergonomis dengan koneksi 2.4GHz yang stabil dan baterai tahan lama. Cocok untuk penggunaan kantor maupun gaming ringan.",
    category: "Electronics",
  ),
  Product(
    name: "Mechanical Keyboard",
    image: "assets/keyboard.jpg",
    price: 450000,
    rating: 4.7,
    description: "Keyboard mekanikal dengan switch biru yang memberikan feedback taktil yang mantap.",
    category: "Electronics",
  ),
];