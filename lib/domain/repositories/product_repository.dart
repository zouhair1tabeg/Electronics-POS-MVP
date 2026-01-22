import '../entities/product.dart';

abstract class IProductRepository {
  Future<List<Product>> getProducts();
  Future<void> addProduct(Product product);
  Future<void> updateStock(String productId, int newQuantity);
  Future<void> deleteProduct(String productId);
}
