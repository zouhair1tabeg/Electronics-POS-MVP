import '../entities/product.dart';

abstract class ISearchRepository {
  Future<List<Product>> searchProducts(String query);
}
