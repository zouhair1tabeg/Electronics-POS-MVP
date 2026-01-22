import 'package:equatable/equatable.dart';
import 'cart_item.dart';

class Sale extends Equatable {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double totalAmount;

  const Sale({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
  });

  @override
  List<Object?> get props => [id, date, items, totalAmount];
}
