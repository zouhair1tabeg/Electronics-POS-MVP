import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/sale.dart';
import '../models/sale_model.dart';

abstract class ISalesRepository {
  Future<void> saveSale(Sale sale);
  Stream<List<Sale>> getSalesHistory();
}

class SalesRepositoryImpl implements ISalesRepository {
  final FirebaseFirestore firestore;

  SalesRepositoryImpl({required this.firestore});

  @override
  Future<void> saveSale(Sale sale) async {
    final saleModel = SaleModel(
      id: sale.id,
      date: sale.date,
      items: sale.items,
      totalAmount: sale.totalAmount,
    );
    await firestore.collection('sales').doc(sale.id).set(saleModel.toMap());
  }

  @override
  Stream<List<Sale>> getSalesHistory() {
    return firestore
        .collection('sales')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => SaleModel.fromSnapshot(doc)).toList();
    });
  }
}
