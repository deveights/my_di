import 'package:flutter/material.dart';
import 'package:my_di/providers/favorites_provider.dart';
import 'package:my_di/screens/home_screen.dart';
import 'package:my_di/services/get_fake_products_service.dart';
import 'package:my_di/services/get_products_service.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FavoritesProvider()),
        Provider(create: (context) => GetProductsService()),
        Provider(create: (context) => GetFakeProductsService()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}
