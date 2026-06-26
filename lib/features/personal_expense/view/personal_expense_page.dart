import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../cubit/expense_cubit.dart';
import '../cubit/expense_state.dart';

class PersonalExpensePage extends StatefulWidget {
  const PersonalExpensePage({super.key});

  @override
  State<PersonalExpensePage> createState() => _PersonalExpensePageState();
}

class _PersonalExpensePageState extends State<PersonalExpensePage> {

  @override
  void initState() {
    super.initState();

    context.read<ExpenseCubit>().loadExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Personal Expenses',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
            letterSpacing: -0.5,
          ),
        ),
        iconTheme: const IconThemeData(
          color: AppColors.textPrimary,
        ),
      ),
      body: BlocBuilder<ExpenseCubit, ExpenseState>(
        builder: (context, state) {

          if (state is ExpenseLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          if (state is ExpenseLoaded) {

  final totalExpense =
      state.expenses
          .where((e) => e.isExpense)
          .fold(
            0.0,
            (sum, e) => sum + e.amount,
          );

  final totalIncome =
      state.expenses
          .where((e) => !e.isExpense)
          .fold(
            0.0,
            (sum, e) => sum + e.amount,
          );

  final balance =
      totalIncome - totalExpense;

  return Column(
    children: [

      /// Summary Card
      Container(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        margin: const EdgeInsets.all(AppDimensions.paddingLg),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: AppDimensions.borderRadiusMd,
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildSummaryItem(
                  label: 'Income',
                  amount: totalIncome,
                  color: AppColors.success,
                  icon: Icons.arrow_downward_rounded,
                ),
                const SizedBox(width: AppDimensions.paddingLg),
                _buildSummaryItem(
                  label: 'Expense',
                  amount: totalExpense,
                  color: AppColors.error,
                  icon: Icons.arrow_upward_rounded,
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingMd),
              decoration: BoxDecoration(
                color: balance >= 0
                    ? AppColors.primaryLight
                    : AppColors.error.withOpacity(0.1),
                borderRadius: AppDimensions.borderRadiusSm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Balance',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Rs ${balance.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: balance >= 0
                          ? AppColors.primary
                          : AppColors.error,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// Expense List
      Expanded(
        child: state.expenses.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 64,
                      color: AppColors.textSecondary.withOpacity(0.5),
                    ),
                    const SizedBox(height: AppDimensions.paddingMd),
                    Text(
                      'No expenses yet',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingLg,
                ),
                itemCount: state.expenses.length,
                itemBuilder: (context, index) {

                  final expense = state.expenses[index];

                  return Container(
                    margin: const EdgeInsets.only(
                      bottom: AppDimensions.paddingMd,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: AppDimensions.borderRadiusMd,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingMd,
                        vertical: AppDimensions.paddingSm,
                      ),
                      leading: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: expense.isExpense
                              ? AppColors.error.withOpacity(0.1)
                              : AppColors.success.withOpacity(0.1),
                          borderRadius: AppDimensions.borderRadiusSm,
                        ),
                        child: Icon(
                          expense.isExpense
                              ? Icons.arrow_upward_rounded
                              : Icons.arrow_downward_rounded,
                          color: expense.isExpense
                              ? AppColors.error
                              : AppColors.success,
                          size: 24,
                        ),
                      ),
                      title: Text(
                        expense.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      subtitle: Text(
                        '${expense.category} • ${expense.isExpense ? "Expense" : "Income"}',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingMd,
                          vertical: AppDimensions.paddingSm,
                        ),
                        decoration: BoxDecoration(
                          color: expense.isExpense
                              ? AppColors.error.withOpacity(0.1)
                              : AppColors.success.withOpacity(0.1),
                          borderRadius: AppDimensions.borderRadiusSm,
                        ),
                        child: Text(
                          'Rs ${expense.amount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: expense.isExpense
                                ? AppColors.error
                                : AppColors.success,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    ],
  );
}

          return const SizedBox();
        },
      ),
      floatingActionButton: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.success,
            ],
          ),
          borderRadius: AppDimensions.borderRadiusMd,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            context.push(
              AppRoutes.addExpense,
              extra: context.read<ExpenseCubit>(),
            );
          },
          backgroundColor: AppColors.transparent,
          foregroundColor: AppColors.card,
          elevation: 0,
          child: const Icon(Icons.add_rounded, size: 28),
        ),
      ),
    );
  }

  Widget _buildSummaryItem({
    required String label,
    required double amount,
    required Color color,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: AppDimensions.borderRadiusSm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 18),
                const SizedBox(width: AppDimensions.paddingSm),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingSm),
            Text(
              'Rs ${amount.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
