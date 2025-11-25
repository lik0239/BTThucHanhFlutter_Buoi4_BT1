import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrderListScreen extends StatelessWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Đơn hàng của tôi")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("orders")
            .where("userId", isEqualTo: user?.uid)
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Chưa có đơn hàng nào."));
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, i) {
              final order = orders[i].data() as Map<String, dynamic>;
              final total = order["totalPrice"] ?? 0.0;
              final items = List<Map<String, dynamic>>.from(order["items"]);
              final createdAt = order["createdAt"]?.toDate();

              return Card(
                margin: const EdgeInsets.all(10),
                child: ExpansionTile(
                  title: Text("Đơn hàng #${orders[i].id.substring(0, 6)}"),
                  subtitle: Text("Tổng tiền: \$${total.toStringAsFixed(2)}"),
                  children: [
                    for (var item in items)
                      ListTile(
                        leading: Image.network(item["image"], width: 40),
                        title: Text(item["title"]),
                        trailing: Text("\$${item["price"]}"),
                      ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Ngày đặt: ${createdAt != null ? createdAt.toString().substring(0, 16) : 'N/A'}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
