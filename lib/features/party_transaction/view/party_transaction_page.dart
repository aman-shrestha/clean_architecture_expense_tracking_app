import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/enums/transaction_type.dart';
import '../../../../shared/widgets/amount_input_field.dart';
import '../../../../shared/widgets/calculator_keypad.dart';
import '../../../../shared/widgets/date_selector_field.dart';

import '../cubit/party_transaction_cubit.dart';
import '../cubit/party_transaction_state.dart';

class PartyTransactionPage extends StatelessWidget {
  const PartyTransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PartyTransactionCubit(),
      child: const _PartyTransactionView(),
    );
  }
}

class _PartyTransactionView extends StatefulWidget {
  const _PartyTransactionView();

  @override
  State<_PartyTransactionView> createState() =>
      _PartyTransactionViewState();
}

class _PartyTransactionViewState
    extends State<_PartyTransactionView> {
  final TextEditingController _descriptionController =
      TextEditingController();

  final FocusNode _descriptionFocusNode =
      FocusNode();

  @override
  void dispose() {
    _descriptionController.dispose();
    _descriptionFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Party Transaction",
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary,
              AppColors.primaryLight,
              AppColors.background,
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<
              PartyTransactionCubit,
              PartyTransactionState>(
            builder: (context, state) {
              final transactionColor =
                  state.transactionType ==
                          TransactionType.lend
                      ? AppColors.primary
                      : AppColors.error;
              final transactionGradient =
                  state.transactionType ==
                          TransactionType.lend
                      ? const LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.success,
                          ],
                        )
                      : const LinearGradient(
                          colors: [
                            AppColors.errorLight,
                            AppColors.error,
                          ],
                        );

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingXl,
                  vertical: AppDimensions.paddingLg,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppDimensions.paddingSm),

                    /// Transaction Type
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius:
                            AppDimensions.borderRadiusMd,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black
                                .withOpacity(0.04),
                            blurRadius: 12,
                            offset:
                                const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding:
                          const EdgeInsets.all(AppDimensions.paddingXs),
                      child: Row(
                        children: [
                          Expanded(
                            child: AnimatedContainer(
                              duration:
                                  const Duration(
                                      milliseconds:
                                          200),
                              curve:
                                  Curves.easeInOut,
                              child: ChoiceChip(
                                label: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment
                                          .center,
                                  children: [
                                    Icon(
                                      Icons
                                          .arrow_upward_rounded,
                                      size: 18,
                                      color: state
                                                  .transactionType ==
                                              TransactionType
                                                  .lend
                                          ? AppColors
                                              .card
                                          : AppColors
                                              .textSecondary,
                                    ),
                                    const SizedBox(
                                        width: 6),
                                    const Text(
                                        'Lend'),
                                  ],
                                ),
                                selected: state
                                        .transactionType ==
                                    TransactionType
                                        .lend,
                                selectedColor:
                                    transactionColor,
                                backgroundColor:
                                    AppColors
                                        .transparent,
                                labelStyle:
                                    TextStyle(
                                      color: state
                                                  .transactionType ==
                                              TransactionType
                                                  .lend
                                          ? AppColors
                                              .card
                                          : AppColors
                                              .textSecondary,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                                side: BorderSide
                                    .none,
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      AppDimensions
                                          .borderRadiusSm,
                                ),
                                onSelected: (_) {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .selectLend();
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: AppDimensions.paddingSm),
                          Expanded(
                            child: AnimatedContainer(
                              duration:
                                  const Duration(
                                      milliseconds:
                                          200),
                              curve:
                                  Curves.easeInOut,
                              child: ChoiceChip(
                                label: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment
                                          .center,
                                  children: [
                                    Icon(
                                      Icons
                                          .arrow_downward_rounded,
                                      size: 18,
                                      color: state
                                                  .transactionType ==
                                              TransactionType
                                                  .borrow
                                          ? AppColors
                                              .card
                                          : AppColors
                                              .textSecondary,
                                    ),
                                    const SizedBox(
                                        width: 6),
                                    const Text(
                                        'Borrow'),
                                  ],
                                ),
                                selected: state
                                        .transactionType ==
                                    TransactionType
                                        .borrow,
                                selectedColor:
                                    transactionColor,
                                backgroundColor:
                                    AppColors
                                        .transparent,
                                labelStyle:
                                    TextStyle(
                                      color: state
                                                  .transactionType ==
                                              TransactionType
                                                  .borrow
                                          ? AppColors
                                              .card
                                          : AppColors
                                              .textSecondary,
                                      fontWeight:
                                          FontWeight
                                              .w600,
                                    ),
                                side: BorderSide
                                    .none,
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      AppDimensions
                                          .borderRadiusSm,
                                ),
                                onSelected: (_) {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .selectBorrow();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppDimensions.spacingLg),

                    /// Amount
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius:
                            AppDimensions.borderRadiusMd,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black
                                .withOpacity(0.04),
                            blurRadius: 12,
                            offset:
                                const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding:
                          const EdgeInsets.all(AppDimensions.paddingLg),
                      child: AmountInputField(
                        amount: state.amount,
                        preview: state.preview,
                        onTap: () {
                          FocusScope.of(context)
                              .unfocus();

                          context
                              .read<
                                  PartyTransactionCubit>()
                              .showCalculator();
                        },
                      ),
                    ),

                    const SizedBox(height: AppDimensions.spacingMd),

                    /// Description Reveal
                    AnimatedSwitcher(
                      duration: const Duration(
                        milliseconds: 300,
                      ),
                      transitionBuilder:
                          (child, animation) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(
                                0, -0.1),
                            end: Offset.zero,
                          ).animate(animation),
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                      child: state.showDescription
                          ? Container(
                              key: const ValueKey(
                                  'description'),
                              decoration:
                                  BoxDecoration(
                                color: AppColors.card,
                                borderRadius:
                                    AppDimensions
                                        .borderRadiusMd,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors
                                        .black
                                        .withOpacity(
                                            0.04),
                                    blurRadius: 12,
                                    offset:
                                        const Offset(
                                            0, 4),
                                  ),
                                ],
                              ),
                              padding:
                                  const EdgeInsets
                                      .all(AppDimensions.paddingLg),
                              child: TextField(
                                controller:
                                    _descriptionController,
                                focusNode:
                                    _descriptionFocusNode,
                                maxLines: 4,
                                minLines: 2,
                                textInputAction: TextInputAction.done,
                                onSubmitted: (_) {
                                  FocusScope.of(context).unfocus();
                                },
                                style:
                                    const TextStyle(
                                  color: AppColors
                                      .textPrimary,
                                  fontSize: 16,
                                ),
                                decoration:
                                    InputDecoration(
                                  labelText:
                                      'Description',
                                  labelStyle:
                                      const TextStyle(
                                    color: AppColors
                                        .textSecondary,
                                  ),
                                  hintText:
                                      'Enter transaction description',
                                  hintStyle:
                                      TextStyle(
                                    color: AppColors
                                        .textSecondary
                                        .withOpacity(
                                            0.6),
                                  ),
                                  prefixIcon:
                                      const Icon(
                                    Icons
                                        .description_outlined,
                                    color: AppColors
                                        .textSecondary,
                                  ),
                                  border:
                                      OutlineInputBorder(
                                    borderRadius:
                                        AppDimensions
                                            .borderRadiusSm,
                                    borderSide:
                                        BorderSide
                                            .none,
                                  ),
                                  enabledBorder:
                                      OutlineInputBorder(
                                    borderRadius:
                                        AppDimensions
                                            .borderRadiusSm,
                                    borderSide:
                                        const BorderSide(
                                      color: AppColors
                                          .border,
                                    ),
                                  ),
                                  focusedBorder:
                                      OutlineInputBorder(
                                    borderRadius:
                                        AppDimensions
                                            .borderRadiusSm,
                                    borderSide:
                                        const BorderSide(
                                      color: AppColors
                                          .primary,
                                      width: 2,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor:
                                      AppColors
                                          .background,
                                ),
                                onTap: () {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .hideCalculator();
                                },
                                onChanged:
                                    (value) {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .updateDescription(
                                        value,
                                      );
                                },
                              ),
                            )
                          : const SizedBox(),
                    ),

                    const SizedBox(height: AppDimensions.spacingMd),

                    /// Date Reveal
                    AnimatedSwitcher(
                      duration: const Duration(
                        milliseconds: 300,
                      ),
                      transitionBuilder:
                          (child, animation) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(
                                0, -0.1),
                            end: Offset.zero,
                          ).animate(animation),
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                      child: state.showDate
                          ? Container(
                              key: const ValueKey(
                                  'date'),
                              decoration:
                                  BoxDecoration(
                                color: AppColors.card,
                                borderRadius:
                                    AppDimensions
                                        .borderRadiusMd,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors
                                        .black
                                        .withOpacity(
                                            0.04),
                                    blurRadius: 12,
                                    offset:
                                        const Offset(
                                            0, 4),
                                  ),
                                ],
                              ),
                              padding:
                                  const EdgeInsets
                                      .all(AppDimensions.paddingLg),
                              child:
                                  DateSelectorField(
                                date: state
                                    .selectedDate,
                                onTap: () async {
                                  final selected =
                                      await showDatePicker(
                                    context:
                                        context,
                                    initialDate:
                                        state
                                            .selectedDate,
                                    firstDate:
                                        DateTime(
                                            2020),
                                    lastDate:
                                        DateTime(
                                            2100),
                                    builder: (context,
                                        child) {
                                      return Theme(
                                        data: Theme.of(
                                                context)
                                            .copyWith(
                                          colorScheme:
                                              const ColorScheme
                                                  .light(
                                            primary:
                                                AppColors
                                                    .primary,
                                            onPrimary:
                                                AppColors
                                                    .card,
                                            surface:
                                                AppColors
                                                    .card,
                                            onSurface:
                                                AppColors
                                                    .textPrimary,
                                          ),
                                        ),
                                        child: child!,
                                      );
                                    },
                                  );

                                  if (selected !=
                                      null) {
                                    context
                                        .read<
                                            PartyTransactionCubit>()
                                        .updateDate(
                                          selected,
                                        );
                                  }
                                },
                              ),
                            )
                          : const SizedBox(),
                    ),

                    const SizedBox(height: AppDimensions.spacingMd),

                    /// Save Button Reveal
                    AnimatedSwitcher(
                      duration: const Duration(
                        milliseconds: 300,
                      ),
                      transitionBuilder:
                          (child, animation) {
                        return ScaleTransition(
                          scale: animation,
                          child: child,
                        );
                      },
                      child: state.showSaveButton
                          ? Container(
                              key: const ValueKey(
                                  'save'),
                              width: double.infinity,
                              height: 56,
                              decoration:
                                  BoxDecoration(
                                gradient:
                                    transactionGradient,
                                borderRadius:
                                    AppDimensions
                                        .borderRadiusMd,
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        transactionColor
                                            .withOpacity(
                                                0.4),
                                    blurRadius: 16,
                                    offset:
                                        const Offset(
                                            0, 8),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                style:
                                    ElevatedButton
                                        .styleFrom(
                                backgroundColor:
                                    AppColors
                                        .transparent,
                                  foregroundColor:
                                      AppColors.card,
                                  shadowColor:
                                      AppColors
                                          .transparent,
                                  shape:
                                      RoundedRectangleBorder(
                                    borderRadius:
                                        AppDimensions
                                            .borderRadiusMd,
                                  ),
                                ),
                                onPressed: () {
                                  debugPrint(
                                    'Type: ${state.transactionType.name}',
                                  );

                                  debugPrint(
                                    'Amount: ${state.amount}',
                                  );

                                  debugPrint(
                                    'Description: ${state.description}',
                                  );

                                  debugPrint(
                                    'Date: ${state.selectedDate}',
                                  );

                                  ScaffoldMessenger
                                          .of(
                                              context)
                                      .showSnackBar(
                                    SnackBar(
                                      content:
                                          const Text(
                                        'Transaction Saved',
                                      ),
                                      backgroundColor:
                                          transactionColor,
                                      behavior:
                                          SnackBarBehavior
                                              .floating,
                                      shape:
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            AppDimensions
                                                .borderRadiusSm,
                                      ),
                                    ),
                                  );
                                },
                                child: const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment
                                          .center,
                                  children: [
                                    Icon(
                                      Icons
                                          .check_circle_outline_rounded,
                                      size: 22,
                                    ),
                                    SizedBox(
                                        width: 8),
                                    Text(
                                      'Save Transaction',
                                      style:
                                          TextStyle(
                                        fontSize: 16,
                                        fontWeight:
                                            FontWeight
                                                .w600,
                                        letterSpacing:
                                            0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox(),
                    ),

                    const SizedBox(height: AppDimensions.spacingLg),

                    /// Calculator
                    AnimatedSwitcher(
                      duration: const Duration(
                        milliseconds: 250,
                      ),
                      child: state
                              .isCalculatorVisible
                          ? Container(
                              key: const ValueKey(
                                  'calculator'),
                              decoration:
                                  BoxDecoration(
                                color: AppColors.card,
                                borderRadius:
                                    AppDimensions
                                        .borderRadiusLg,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors
                                        .black
                                        .withOpacity(
                                            0.08),
                                    blurRadius: 24,
                                    offset:
                                        const Offset(
                                            0, 8),
                                  ),
                                ],
                              ),
                              padding:
                                  const EdgeInsets
                                      .all(AppDimensions.paddingMd),
                              child:
                                  CalculatorKeypad(
                                onKeyPressed:
                                    (key) {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .onKeyPressed(
                                        key,
                                      );
                                },
                                onBackspace:
                                    () {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .onBackspace();
                                },
                                onClear: () {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .onClear();
                                },
                                onDone: () {
                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .onDone();

                                  context
                                      .read<
                                          PartyTransactionCubit>()
                                      .hideCalculator();
                                },
                              ),
                            )
                          : const SizedBox(),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}