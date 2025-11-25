import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.image, height: 260),
            const SizedBox(height: 10),
            Text(product.title, style: const TextStyle(fontSize: 22)),
            Text("\$${product.price}",
                style: const TextStyle(fontSize: 18, color: Colors.red)),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(product.description),
            ),
            ElevatedButton(
              onPressed: () {
                // ✅ thêm sản phẩm vào giỏ hàng
                Provider.of<CartProvider>(context, listen: false)
                    .addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Đã thêm vào giỏ hàng")),
                );
              },
              child: const Text("Thêm vào giỏ hàng"),
            )
          ],
        ),
      ),
    );
  }
}
