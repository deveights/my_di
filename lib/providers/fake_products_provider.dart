import 'package:flutter/material.dart';
import 'package:my_di/models/fake_product.dart';
import 'package:my_di/services/get_fake_products_service.dart';

class FakeProductsProvider with ChangeNotifier {
  GetFakeProductsService service;
  FakeProductsProvider({required this.service});

  String? _errorMessage;
  bool _isLoading = false;
  bool _hasLoaded = false;

  List<FakeProduct> _fakeProducts = [];

  Future<void> fetchFakeProducts() async {
    final fetchFakeProducts = await service.getFakeProducts();

    print(fetchFakeProducts);
  }
}
