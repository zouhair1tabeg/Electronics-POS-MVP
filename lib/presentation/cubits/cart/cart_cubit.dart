import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/entities/cart_item.dart';
import 'cart_state.dart';

import '../../../domain/entities/sale.dart';
import '../../../data/repositories/sales_repository.dart';

class CartCubit extends Cubit<CartState> {
  final ISalesRepository salesRepository;

  CartCubit({required this.salesRepository}) : super(CartInitial());

  final List<CartItem> _items = [];

  void addToCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(quantity: _items[index].quantity + 1);
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    emit(_mapItemsToState());
  }

  void removeFromCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index] = _items[index].copyWith(quantity: _items[index].quantity - 1);
      } else {
        _items.removeAt(index);
      }
      emit(_mapItemsToState());
    }
  }

  void clearCart() {
    _items.clear();
    emit(const CartUpdated(items: [], total: 0));
  }

  Future<void> checkout() async {
    if (_items.isEmpty) return;
    
    try {
      final double total = _items.fold(0, (sum, item) => sum + item.total);
      final sale = Sale(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        date: DateTime.now(),
        items: List.from(_items),
        totalAmount: total,
      );

      await salesRepository.saveSale(sale);
      clearCart();
    } catch (e) {
      // For now we just print, but ideally we emit CartError
      print('Checkout error: $e'); 
    }
  }

  CartUpdated _mapItemsToState() {
    double total = _items.fold(0, (sum, item) => sum + item.total);
    return CartUpdated(items: List.from(_items), total: total);
  }
}
