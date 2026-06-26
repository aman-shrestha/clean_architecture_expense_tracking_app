import '../../domain/entities/expense.dart';

class ExpenseModel extends Expense {

  const ExpenseModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.date,
    required super.category,
    required super.isExpense,
  });

  factory ExpenseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ExpenseModel(
      id: json['id'],
      title: json['title'],
      amount: json['amount'],
      date: DateTime.parse(json['date']),
      category: json['category'],
      isExpense: json['isExpense'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category,
      'isExpense': isExpense,
    };
  }
}