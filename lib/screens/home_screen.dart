import 'package:flutter/material.dart';
import 'package:my_di/const/dummy_data.dart';
import 'package:my_di/providers/fake_products_provider.dart';
import 'package:my_di/providers/favorites_provider.dart';
import 'package:my_di/providers/products_provider.dart';
import 'package:my_di/screens/favorites_screen.dart';
import 'package:my_di/screens/products_screen.dart';
import 'package:my_di/services/get_fake_products_service.dart';
import 'package:my_di/services/get_products_service.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dependency Injection Sample')),
      body: SafeArea(
        child: Consumer<FavoritesProvider>(
          builder: (_, itemsProvider, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              ...mockData.map(
                (data) => Container(
                  padding: EdgeInsets.all(8),
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Row(
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [Text(data.title), Text(data.description)],
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {
                          if (itemsProvider.items.contains(data)) {
                            itemsProvider.removeFavorite(data);
                          } else {
                            itemsProvider.addFavorite(data);
                          }
                        },
                        icon: Icon(
                          itemsProvider.items.contains(data)
                              ? Icons.remove
                              : Icons.add,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.amber.withAlpha(
                            (255 * 0.2).toInt(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(MediaQuery.sizeOf(context).width, 44),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ChangeNotifierProvider(
                          create: (context) => ProductsProvider(
                            service: context.read<GetProductsService>(),
                          ),
                          child: ProductsScreen(),
                        ),
                      ),
                    );
                  },
                  child: Text('Go to Products'),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(MediaQuery.sizeOf(context).width, 44),
                  ),
                  onPressed: () {
                    // Navigator.of(context).push(
                    //   MaterialPageRoute(
                    //     builder: (context) => FavoritesScreen(),
                    //   ),
                    // );

                    ChangeNotifierProvider(
                      create: (context) {
                        return FakeProductsProvider(
                          service: context.read<GetFakeProductsService>(),
                        );
                      },
                    );
                  },
                  child: Text('Favorites'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
