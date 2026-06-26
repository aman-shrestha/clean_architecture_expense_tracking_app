import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../cubit/expense_cubit.dart';
import '../domain/entities/expense.dart';

import '../../calculator/cubit/calculator_cubit.dart';
import '../../calculator/cubit/calculator_state.dart';
import '../../../shared/widgets/calculator_keypad.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() =>
      _AddExpensePageState();
}

enum InputMode {
  calculator,
  keyboard,
}

class _AddExpensePageState
    extends State<AddExpensePage> {

  final _descriptionController =
      TextEditingController();

  final _categoryController =
      TextEditingController();
  final _descriptionFocus =
      FocusNode();

  final _categoryFocus =
      FocusNode();
  bool isExpense = true;

  String _amount = '0';

  InputMode inputMode =
      InputMode.calculator;
  DateTime selectedDate =
      DateTime.now();

  @override
  void initState() {
    super.initState();
    // Clear calculator when entering this page
    context.read<CalculatorCubit>().clear();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _categoryController.dispose();
    _descriptionFocus.dispose();
    _categoryFocus.dispose();
    super.dispose();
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
          'Add Transaction',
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),

        child: Column(
          children: [

            /// Expense / Income Toggle
            Container(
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
              padding: const EdgeInsets.all(AppDimensions.paddingXs),
              child: Row(
                children: [
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: ChoiceChip(
                        label: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.arrow_upward_rounded,
                              size: 18,
                              color: isExpense
                                  ? AppColors.card
                                  : AppColors.textSecondary,
                            ),
                            const SizedBox(width: AppDimensions.paddingSm),
                            const Text('Expense'),
                          ],
                        ),
                        selected: isExpense,
                        selectedColor: AppColors.error,
                        backgroundColor: AppColors.transparent,
                        labelStyle: TextStyle(
                          color: isExpense
                              ? AppColors.card
                              : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppDimensions.borderRadiusSm,
                        ),
                        onSelected: (_) {
                          setState(() {
                            isExpense = true;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.paddingMd),
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: ChoiceChip(
                        label: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.arrow_downward_rounded,
                              size: 18,
                              color: !isExpense
                                  ? AppColors.card
                                  : AppColors.textSecondary,
                            ),
                            const SizedBox(width: AppDimensions.paddingSm),
                            const Text('Income'),
                          ],
                        ),
                        selected: !isExpense,
                        selectedColor: AppColors.success,
                        backgroundColor: AppColors.transparent,
                        labelStyle: TextStyle(
                          color: !isExpense
                              ? AppColors.card
                              : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppDimensions.borderRadiusSm,
                        ),
                        onSelected: (_) {
                          setState(() {
                            isExpense = false;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacingLg),

            /// Amount Display
            GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();

                setState(() {
                  inputMode = InputMode.calculator;
                });
              },
              child: BlocBuilder<
                  CalculatorCubit,
                  CalculatorState>(
                builder: (context, state) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppDimensions.paddingXl),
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
                    alignment: Alignment.centerRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Amount',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary.withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: AppDimensions.paddingSm),
                        Text(
                          'Rs ${state.display}',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: isExpense
                                ? AppColors.error
                                : AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: AppDimensions.spacingMd),

            if (inputMode == InputMode.calculator)

              Container(
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: AppDimensions.borderRadiusLg,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(AppDimensions.paddingMd),
                child: CalculatorKeypad(
                  onKeyPressed: context.read<CalculatorCubit>().pressKey,
                  onBackspace: context.read<CalculatorCubit>().backspace,
                  onClear: context.read<CalculatorCubit>().clear,
                  onDone: context.read<CalculatorCubit>().equals,
                ),
              ),

            /// Progressive Reveal
            BlocBuilder<
                CalculatorCubit,
                CalculatorState>(
              builder: (context, state) {

                final shouldShow =
                    state.display != '0' &&
                    state.display.isNotEmpty;

                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, -0.1),
                        end: Offset.zero,
                      ).animate(animation),
                      child: FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                    );
                  },
                  child: !shouldShow
                      ? const SizedBox()
                      : Column(
                          key: const ValueKey('fields'),
                          children: [

                            const SizedBox(height: AppDimensions.spacingLg),

                            /// Category
                            Container(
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
                              padding: const EdgeInsets.all(AppDimensions.paddingLg),
                              child: TextField(
                                focusNode: _categoryFocus,
                                onTap: () {
                                  setState(() {
                                    inputMode = InputMode.keyboard;
                                  });
                                },
                                controller: _categoryController,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 16,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Category',
                                  labelStyle: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                  hintText: 'Enter category',
                                  hintStyle: TextStyle(
                                    color: AppColors.textSecondary.withOpacity(0.6),
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.category_outlined,
                                    color: AppColors.textSecondary,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: AppDimensions.borderRadiusSm,
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: AppDimensions.borderRadiusSm,
                                    borderSide: const BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: AppDimensions.borderRadiusSm,
                                    borderSide: const BorderSide(
                                      color: AppColors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.background,
                                ),
                              ),
                            ),

                            const SizedBox(height: AppDimensions.spacingMd),

                            /// Description
                            Container(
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
                              padding: const EdgeInsets.all(AppDimensions.paddingLg),
                              child: TextField(
                                focusNode: _descriptionFocus,
                                onTap: () {
                                  setState(() {
                                    inputMode = InputMode.keyboard;
                                  });
                                },
                                controller: _descriptionController,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 16,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Description',
                                  labelStyle: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                  hintText: 'Enter description',
                                  hintStyle: TextStyle(
                                    color: AppColors.textSecondary.withOpacity(0.6),
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.description_outlined,
                                    color: AppColors.textSecondary,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: AppDimensions.borderRadiusSm,
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: AppDimensions.borderRadiusSm,
                                    borderSide: const BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: AppDimensions.borderRadiusSm,
                                    borderSide: const BorderSide(
                                      color: AppColors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.background,
                                ),
                              ),
                            ),

                            const SizedBox(height: AppDimensions.spacingMd),

                            /// Date
                            Container(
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
                                  horizontal: AppDimensions.paddingLg,
                                  vertical: AppDimensions.paddingSm,
                                ),
                                leading: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.1),
                                    borderRadius: AppDimensions.borderRadiusSm,
                                  ),
                                  child: const Icon(
                                    Icons.calendar_today_rounded,
                                    color: AppColors.primary,
                                  ),
                                ),
                                title: const Text(
                                  'Date',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                subtitle: Text(
                                  selectedDate.toString().split(' ')[0],
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.textSecondary,
                                ),
                                onTap: () async {

                                  final picked =
                                      await showDatePicker(
                                    context: context,
                                    initialDate: selectedDate,
                                    firstDate: DateTime(2020),
                                    lastDate: DateTime(2100),
                                    builder: (context, child) {
                                      return Theme(
                                        data: Theme.of(context).copyWith(
                                          colorScheme: const ColorScheme.light(
                                            primary: AppColors.primary,
                                            onPrimary: AppColors.card,
                                            surface: AppColors.card,
                                            onSurface: AppColors.textPrimary,
                                          ),
                                        ),
                                        child: child!,
                                      );
                                    },
                                  );

                                  if (picked != null) {
                                    setState(() {
                                      selectedDate = picked;
                                    });
                                  }
                                },
                              ),
                            ),

                            const SizedBox(height: AppDimensions.spacingLg),

                            /// Save Button
                            Container(
                              width: double.infinity,
                              height: 56,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    isExpense ? AppColors.error : AppColors.success,
                                    isExpense ? AppColors.errorLight : AppColors.primary,
                                  ],
                                ),
                                borderRadius: AppDimensions.borderRadiusMd,
                                boxShadow: [
                                  BoxShadow(
                                    color: (isExpense ? AppColors.error : AppColors.success).withOpacity(0.4),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.transparent,
                                  foregroundColor: AppColors.card,
                                  shadowColor: AppColors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: AppDimensions.borderRadiusMd,
                                  ),
                                ),
                                onPressed: () {

                                  final amount =
                                      double.tryParse(
                                            context
                                                .read<CalculatorCubit>()
                                                .state
                                                .display,
                                          ) ??
                                          0;

                                  final expense = Expense(
                                    id: const Uuid().v4(),
                                    title: _descriptionController.text,
                                    amount: amount,
                                    date: selectedDate,
                                    category: _categoryController.text,
                                    isExpense: isExpense,
                                  );

                                  context.read<ExpenseCubit>().add(expense);

                                  Navigator.pop(context);
                                },
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: 22,
                                    ),
                                    SizedBox(width: AppDimensions.paddingSm),
                                    Text(
                                      'Save Transaction',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                );
              },),
          ],
        ),
      ),
    );
  }
}
