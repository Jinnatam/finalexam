import '../../domain/entities/expense.dart';

class ExpenseModel extends Expense {

  ExpenseModel({
    int? id,
    required String store,
    required double amount,
    required String category,
    required DateTime date,
  }) : super(
          id: id,
          store: store,
          amount: amount,
          category: category,
          date: date,
        );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'store': store,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      store: map['store'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
    );
  }
}