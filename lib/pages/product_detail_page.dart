import '../core/currency.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_list_page.dart' show ProductImage, RatingStars;

class ProductDetailPage extends StatelessWidget {
  final ProductModel product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        backgroundColor: const Color(0xFF064E3B),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 280,
              width: double.infinity,
              child: ProductImage(url: product.image),
            ),
            const SizedBox(height: 16),
            Chip(label: Text(product.category)),
            const SizedBox(height: 8),
            Text(product.title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              formatRupiah(product.price),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF047857),
              ),
            ),
            const SizedBox(height: 8),
            RatingStars(rate: product.ratingRate, count: product.ratingCount),
            const Divider(height: 32),
            const Text('Deskripsi',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(product.description, style: const TextStyle(height: 1.5)),
          ],
        ),
      ),
    );
  }
}
