import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/expense.dart';
import '../bloc/expense_bloc.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  double totalAmount(List<Expense> expenses) {
    return expenses.fold(0, (sum, e) => sum + e.amount);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),

      body: BlocBuilder<ExpenseBloc, List<Expense>>(
        builder: (context, expenses) {

          final total = totalAmount(expenses);

          return Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text(
                    "Total Expenses",
                    style: TextStyle(fontSize: 20),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}