import 'package:flutter/material.dart';
import 'package:pbl6/screens/home/home_screen.dart';
import 'package:pbl6/screens/product/product_list.dart';
import 'package:pbl6/screens/product/product_detail.dart';


class AppRoutes {
static Route<dynamic> generate(RouteSettings settings) {
switch (settings.name) {
case '/':
return MaterialPageRoute(builder: (_) => HomeScreen());
case '/category':
return MaterialPageRoute(builder: (_) => ProductListScreen());
case '/product':
final args = settings.arguments as Map<String, dynamic>?;
return MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: args?['id']));
default:
return MaterialPageRoute(builder: (_) => Scaffold(body: Center(child: Text('Not found'))));
}
}
}