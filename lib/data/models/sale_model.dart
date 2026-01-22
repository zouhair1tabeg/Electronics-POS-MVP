import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/sale.dart';
import '../../domain/entities/cart_item.dart';
import 'product_model.dart'; // Reuse for item mapping if needed

class SaleModel extends Sale {
  const SaleModel({
    required super.id,
    required super.date,
    required super.items,
    required super.totalAmount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': Timestamp.fromDate(date),
      'items': items.map((item) => {
        'productId': item.product.id,
        'productName': item.product.name,
        'quantity': item.quantity,
        'price': item.product.price, // Snapshot price
      }).toList(),
      'totalAmount': totalAmount,
    };
  }

  factory SaleModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SaleModel(
      id: doc.id,
      date: (data['date'] as Timestamp).toDate(),
      totalAmount: (data['totalAmount'] as num).toDouble(),
      items: (data['items'] as List).map((itemData) {
        // Reconstruct basic product info for display
        final product = ProductModel(
            id: itemData['productId'],
            name: itemData['productName'],
            description: '',
            price: (itemData['price'] as num).toDouble(),
            imageUrl: '', 
            stockQuantity: 0);
        return CartItem(product: product, quantity: itemData['quantity']);
      }).toList(),
    );
  }
}
