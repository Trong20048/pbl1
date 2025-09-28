class Product {
final String id;
final String name;
final String imageUrl;
final double price;
final String shortDescription;
final String categoryId;


Product({required this.id, required this.name, required this.imageUrl, required this.price, required this.shortDescription, required this.categoryId});


factory Product.fromJson(Map<String, dynamic> json) {
return Product(
id: json['id'].toString(),
name: json['name'] ?? '',
imageUrl: json['image'] ?? '',
price: double.tryParse(json['price']?.toString() ?? '0') ?? 0,
shortDescription: json['short_description'] ?? '',
categoryId: json['category_id']?.toString() ?? '',
);
}
}