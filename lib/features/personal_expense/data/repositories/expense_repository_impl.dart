import '../../domain/entities/expense.dart';
import '../../domain/entities/repositories/expense_repository.dart';



class ExpenseRepositoryImpl 
    implements ExpenseRepository {


  final List<Expense> expenses = [];


  @override
  Future<void> addExpense(
      Expense expense) async {

    expenses.add(expense);

  }


  @override
  Future<void> deleteExpense(
      String id) async {

    expenses.removeWhere(
      (expense) => expense.id == id
    );

  }


  @override
  Future<List<Expense>> getExpenses() async {

    return expenses;

  }

}