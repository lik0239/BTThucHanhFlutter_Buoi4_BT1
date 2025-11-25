import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';

class OrderService {
  static Future<void> createOrder(List<Product> items, double total) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("⚠️ Không có user đăng nhập!");
        return;
      }

      final order = {
        "userId": user.uid,
        "email": user.email,
        "totalPrice": total,
        "items": items.map((p) => {
          "id": p.id,
          "title": p.title,
          "price": p.price,
          "image": p.image,
        }).toList(),
        "createdAt": FieldValue.serverTimestamp(),
      };

      await FirebaseFirestore.instance.collection("orders").add(order);
      print("✅ Lưu đơn hàng thành công cho ${user.email}");
    } catch (e) {
      print("🔥 Lỗi khi lưu đơn hàng: $e");
    }
  }
}
