import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../domain/entities/sale.dart';
import '../../../../data/repositories/sales_repository.dart';

class SalesHistoryPage extends StatelessWidget {
  const SalesHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // No AppBar, handled by parent or just empty for tab feel
      body: StreamBuilder<List<Sale>>(
        stream: sl<ISalesRepository>().getSalesHistory(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final sales = snapshot.data ?? [];
          if (sales.isEmpty) {
            return const Center(child: Text('No sales yet.'));
          }
          return ListView.builder(
            itemCount: sales.length,
            itemBuilder: (context, index) {
              final sale = sales[index];
              return SaleTile(sale: sale);
            },
          );
        },
      ),
    );
  }
}

class SaleTile extends StatelessWidget {
  final Sale sale;

  const SaleTile({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ExpansionTile(
        title: Text('Sale #${sale.id.substring(sale.id.length - 6)}'),
        subtitle: Text(DateFormat('yyyy-MM-dd HH:mm').format(sale.date)),
        trailing: Text(
          '\$${sale.totalAmount.toStringAsFixed(2)}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green),
        ),
        children: sale.items.map((item) {
          return ListTile(
            title: Text(item.product.name),
            subtitle: Text('Qty: ${item.quantity}'),
            trailing: Text('\$${(item.product.price * item.quantity).toStringAsFixed(2)}'),
          );
        }).toList(),
      ),
    );
  }
}
