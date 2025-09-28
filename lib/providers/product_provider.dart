import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  /// Lấy danh sách sản phẩm theo categoryId từ local assets (hoặc API)
  Future<void> fetchProducts(String categoryId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Đọc file json trong assets (ví dụ: assets/data/products.json)
      final String response = await rootBundle.loadString('assets/data/products.json');
      final data = json.decode(response) as List<dynamic>;

      // Filter theo categoryId (giả sử product có trường categoryId)
      _products = data.map((e) => Product.fromJson(e)).where((p) => p.categoryId == categoryId).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Lỗi load sản phẩm: $e');
      }
      _products = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Lấy product theo id
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((element) => element.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Nếu muốn load tất cả sản phẩm (không filter category)
  Future<void> fetchAllProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      final String response = await rootBundle.loadString('assets/data/products.json');
      final data = json.decode(response) as List<dynamic>;
      _products = data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      _products = [];
    }

    _isLoading = false;
    notifyListeners();
  }
}
