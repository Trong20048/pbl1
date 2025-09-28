import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'routes/app_routes.dart';


class MyApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MultiProvider(
providers: [
//hangeNotifierProvider(create: (_) => AuthProvider()),
ChangeNotifierProvider(create: (_) => ProductProvider()),
],
child: MaterialApp(
title: 'Nhà Thuốc Demo',
theme: ThemeData(primarySwatch: Colors.blue),
initialRoute: '/',
onGenerateRoute: AppRoutes.generate,
),
);
}
}