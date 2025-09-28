import 'package:flutter/material.dart';
import '../../widgets/product_card.dart';


class HomeScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text('Nhà Thuốc')),
drawer: Drawer(child: Text('Drawer menu (build menu tree here)')),
body: SingleChildScrollView(
child: Column(
children: [
SizedBox(height: 12),
// Banner carousel placeholder
Container(height: 180, color: Colors.grey[300]),
SizedBox(height: 12),
// Categories horizontal
Container(height: 100, child: Text('Categories...')),
SizedBox(height: 12),
// Product lists
Padding(
padding: EdgeInsets.symmetric(horizontal: 12),
child: Column(children: [ProductCard(), ProductCard()]),
),
],
),
),
bottomNavigationBar: BottomNavigationBar(items: [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
]),
);
}
}