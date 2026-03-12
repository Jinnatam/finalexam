import 'package:flutter/material.dart';
import '../../domain/entities/expense.dart';

class ExpenseItem extends StatelessWidget {

  final Expense expense;

  const ExpenseItem({
    super.key,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {

    return Hero(
      tag: expense.id ?? expense.store,

      child: Card(
        child: ListTile(
          title: Text(expense.store),
          subtitle: Text(expense.category),

          trailing: Text(
            "\$${expense.amount}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}