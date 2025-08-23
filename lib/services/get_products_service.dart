import 'package:dio/dio.dart';
import 'package:my_di/models/product.dart';

class GetProductsService {
  Dio dio = Dio(BaseOptions(baseUrl: 'https://api.escuelajs.co/api/v1'));

  Future<List<Product>> getProducts() async {
    print('its triggered bro');
    try {
      final response = await dio.get('/products');

      final responseData = (response.data as List)
          .map((e) => Product.fromJson(e))
          .toList();

      print(response.data);

      return responseData;
    } catch (error) {
      rethrow;
    }
  }
}
