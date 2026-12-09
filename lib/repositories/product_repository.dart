import '../core/dio_client.dart';
import '../models/product_model.dart';

class ProductRepository {
  final DioClient _dioClient;
  ProductRepository(this._dioClient);

  /// category == null / 'All' -> GET /products
  /// selain itu -> GET /products/category/{category}
  Future<List<ProductModel>> getProducts({String? category}) async {
    final isAll = category == null || category == 'All';
    final endpoint =
        isAll ? '/products' : '/products/category/${Uri.encodeComponent(category)}';

    // timeout cadangan agar tidak stuck di loading (terutama di Flutter web)
    final response = await _dioClient.client
        .get(endpoint)
        .timeout(const Duration(seconds: 12));

    final list = response.data as List<dynamic>;
    return list
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}