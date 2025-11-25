import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const String api = "https://fakestoreapi.com/products";

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(api));

    final data = jsonDecode(response.body);

    return (data as List)
        .map((json) => Product.fromJson(json))
        .toList();
  }
}
