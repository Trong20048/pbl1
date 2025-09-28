import 'package:flutter/material.dart';


class ProductCard extends StatelessWidget {
@override
Widget build(BuildContext context) {
return Card(
child: ListTile(
leading: Container(width:60, height:60, color: Colors.grey[300]),
title: Text('Tên sản phẩm'),
subtitle: Text('Giá: 100.000đ'),
trailing: ElevatedButton(onPressed: (){}, child: Text('Chọn mua')),
),
);
}
}