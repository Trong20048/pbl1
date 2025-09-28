import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../providers/product_provider.dart';
import '../../widgets/product_card.dart';

class ProductListScreen extends StatelessWidget {
  final String? categoryId;
  final String? categoryName;

  const ProductListScreen({Key? key, this.categoryId, this.categoryName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Lấy ProductProvider từ context
    final productProvider = Provider.of<ProductProvider>(context, listen: false);

    // Khi màn hình mở, load sản phẩm theo category
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (categoryId != null) {
        productProvider.fetchProducts(categoryId!);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName ?? 'Danh sách sản phẩm'),
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final List<Product> products = provider.products;

          if (products.isEmpty) {
            return const Center(child: Text('Không có sản phẩm'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/product',
                    arguments: {'id': product.id},
                  );
                },
                //child: ProductCard(product: product),
              );
            },
          );
        },
      ),
    );
  }
}
