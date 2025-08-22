import 'package:flutter/material.dart';
import 'package:my_di/models/product.dart';
import 'package:my_di/services/get_products_service.dart';

class ProductsProvider with ChangeNotifier {
  final GetProductsService _service;

  ProductsProvider({required GetProductsService service}) : _service = service;

  String? _errorMessage;
  bool _isLoading = false;
  bool hasLoaded = false;

  final List<Product> _products = [];

  List<Product> get products => List.unmodifiable(_products);
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts({bool refresh = false}) async {
    if (_isLoading || (hasLoaded && !refresh)) return;

    _isLoading = true;
    notifyListeners();

    try {
      final fetchedProducts = await _service.getProducts();
      _products
        ..clear()
        ..addAll(fetchedProducts);
      notifyListeners();
    } catch (error) {
      throw Exception(error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
