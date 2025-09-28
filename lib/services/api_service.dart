import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';


class ApiService {
final String baseUrl = 'https://api.yourdomain.com'; // thay bằng API của bạn


Future<List<Product>> fetchProductsByCategory(String categoryId) async {
final res = await http.get(Uri.parse('\$baseUrl/products?category=\$categoryId'));
if (res.statusCode == 200) {
final data = json.decode(res.body) as List;
return data.map((e) => Product.fromJson(e)).toList();
}
throw Exception('Failed to load');
}
}