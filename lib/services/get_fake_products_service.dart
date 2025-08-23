import 'package:dio/dio.dart';
import 'package:my_di/models/fake_product.dart';

class GetFakeProductsService {
  Dio dio = Dio(BaseOptions(baseUrl: 'https://fakestoreapi.com'));

  //continue with multiple service called dependency injection

  Future<List<FakeProduct>> getFakeProducts() async {
    try {
      final response = await dio.get('/products');

      final responseData = (response.data as List)
          .map((fakeProduct) => FakeProduct.fromJson(fakeProduct))
          .toList();
      return responseData;
    } catch (error) {
      rethrow;
    }
  }
}
