import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';
import '../services/order_service.dart';
import 'order_success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Giỏ hàng")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (_, i) {
                final product = cart.items[i];
                return ListTile(
                  leading: Image.network(product.image, height: 50),
                  title: Text(product.title),
                  trailing: Text("\$${product.price}"),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  "Tổng tiền: \$${cart.getTotalPrice()}",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () async {
                    print("🛒 Gọi OrderService.createOrder...");
                    await OrderService.createOrder(cart.items, cart.getTotalPrice());
                    print("✅ Đã gọi OrderService xong!");

                    cart.clearCart();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Đã lưu đơn hàng thành công!")),
                    );
                  },
                  child: const Text("Thanh toán"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
