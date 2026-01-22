import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/repositories/product_repository.dart';

// State
abstract class ProductListState extends Equatable {
  const ProductListState();
  @override
  List<Object> get props => [];
}

class ProductListInitial extends ProductListState {}
class ProductListLoading extends ProductListState {}
class ProductListLoaded extends ProductListState {
  final List<Product> products;
  const ProductListLoaded(this.products);
  @override
  List<Object> get props => [products];
}
class ProductListError extends ProductListState {
  final String message;
  const ProductListError(this.message);
}

// Cubit
class ProductListCubit extends Cubit<ProductListState> {
  final IProductRepository repository;

  ProductListCubit({required this.repository}) : super(ProductListInitial());

  Future<void> loadProducts() async {
    emit(ProductListLoading());
    try {
      final products = await repository.getProducts();
      emit(ProductListLoaded(products));
    } catch (e) {
      emit(ProductListError(e.toString()));
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      await repository.deleteProduct(productId);
      loadProducts();
    } catch (e) {
      emit(ProductListError('Failed to delete product: $e'));
    }
  }
}
