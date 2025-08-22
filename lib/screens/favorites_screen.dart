import 'package:flutter/material.dart';
import 'package:my_di/providers/favorites_provider.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final itemsProvider = Provider.of<FavoritesProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Hello This is Favorites')),
      body: Consumer<FavoritesProvider>(
        builder: (context, value, child) => Column(
          children: [
            ...itemsProvider.items.map((item) => Text(item.title)),
            child!,
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            print('Hello World');
          },
          child: Text('Hello Erish Pogi'),
        ),
      ),
    );
  }
}
