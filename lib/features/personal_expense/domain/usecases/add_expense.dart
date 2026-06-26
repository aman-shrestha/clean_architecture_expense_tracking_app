import '../entities/expense.dart';
import '../entities/repositories/expense_repository.dart';



class AddExpense {

  final ExpenseRepository repository;


  AddExpense(this.repository);


  Future<void> call(
    Expense expense,
  ) async {

    return repository.addExpense(expense);

  }

}