
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/transactions/transaction_provider.dart';
import 'package:myapp/src/common/models/transaction.dart';
import 'package:intl/intl.dart';
import 'package:myapp/src/features/transactions/add_transaction_screen.dart';

class TransactionListScreen extends StatelessWidget {
  const TransactionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AddTransactionScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, transactionProvider, child) {
          final transactions = transactionProvider.transactions;
          return ListView.builder(
            itemCount: transactions.length,
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              return ListTile(
                leading: Icon(
                  transaction.type == TransactionType.income ? Icons.arrow_downward : Icons.arrow_upward,
                  color: transaction.type == TransactionType.income ? Colors.green : Colors.red,
                ),
                title: Text(transaction.category),
                subtitle: Text(DateFormat.yMMMd().format(transaction.date)),
                trailing: Text(
                  '\$${transaction.amount.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: transaction.type == TransactionType.income ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  // TODO: Implement edit transaction
                },
              );
            },
          );
        },
      ),
    );
  }
}
