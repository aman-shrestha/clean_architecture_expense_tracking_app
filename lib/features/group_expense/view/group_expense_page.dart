import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/widgets/calculator_keypad.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';

import '../../calculator/cubit/calculator_cubit.dart';
import '../../calculator/cubit/calculator_state.dart';

import '../cubit/group_expense_cubit.dart';
import '../cubit/group_expense_state.dart';


class GroupExpensePage extends StatefulWidget {
  const GroupExpensePage({
    super.key,
  });

  @override
  State<GroupExpensePage> createState() =>
      _GroupExpensePageState();
}



class _GroupExpensePageState
    extends State<GroupExpensePage> with SingleTickerProviderStateMixin {


  final DraggableScrollableController sheetController =
      DraggableScrollableController();

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isSheetExpanded = false;


  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    sheetController.addListener(_onSheetChanged);

    // Clear calculator when entering this page
    context.read<CalculatorCubit>().clear();

    context
        .read<GroupExpenseCubit>()
        .loadDummyMembers();
  }

  void _onSheetChanged() {
    final currentSize = sheetController.size;
    final isExpanded = currentSize > 0.3;

    if (_isSheetExpanded != isExpanded) {
      setState(() {
        _isSheetExpanded = isExpanded;
      });
    }
  }

  @override
  void dispose() {
    sheetController.removeListener(_onSheetChanged);
    _animationController.dispose();
    sheetController.dispose();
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
          "Group Expense",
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
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => _showInfoBottomSheet(context),
            color: AppColors.textSecondary,
          ),
        ],
      ),


      body: BlocBuilder<
          GroupExpenseCubit,
          GroupExpenseState>(


        builder:
            (context,state) {

          final totalAmount = double.tryParse(
            context.read<CalculatorCubit>().state.display,
          ) ?? 0;

          final perPerson = state.members.isNotEmpty
              ? totalAmount / state.members.length
              : 0.0;

          return Stack(

            children: [


              Padding(

                padding:
                    const EdgeInsets.only(
                  bottom: 120,
                ),

                child: ListView(

                  padding:
                      const EdgeInsets.all(AppDimensions.paddingLg),


                  children: [


                    _amountCard(
                      context,
                      state,
                    ),


                    const SizedBox(
                      height: AppDimensions.spacingLg,
                    ),


                    _splitSelector(
                      context,
                      state,
                    ),


                    const SizedBox(
                      height: AppDimensions.spacingLg,
                    ),



                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                      children: [

                        const Text(

                          "Members",

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),

                        ),


                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingMd,
                            vertical: AppDimensions.paddingSm,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: AppDimensions.borderRadiusSm,
                          ),
                          child: Text(

                            "${state.members.length} people",

                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),

                          ),
                        ),

                      ],
                    ),



                    const SizedBox(
                      height: AppDimensions.paddingLg,
                    ),




                    ...state.members.asMap().entries.map(

                      (entry){

                        final index = entry.key;
                        final member = entry.value;

                        final selected =
                            state.selectedMemberId ==
                                member.id;

                        final memberShare = state.splitType == SplitType.equal
                            ? perPerson
                            : member.share;

                        return AnimatedContainer(

                          duration:
                              const Duration(
                                milliseconds: 200,
                              ),

                          margin:
                              const EdgeInsets.only(
                            bottom: AppDimensions.paddingMd,
                          ),


                          child: GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              if (state.splitType == SplitType.custom) {
                                context
                                    .read<GroupExpenseCubit>()
                                    .setCalculatorOwnerForMember(member.id);

                                sheetController.animateTo(
                                  0.65,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOut,
                                );
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.card,
                                borderRadius: AppDimensions.borderRadiusMd,
                                boxShadow: [
                                  BoxShadow(
                                    color: selected
                                        ? AppColors.primary.withOpacity(0.2)
                                        : AppColors.black.withOpacity(0.04),
                                    blurRadius: selected ? 16 : 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                border: selected
                                    ? Border.all(
                                        color: AppColors.primary,
                                        width: 2,
                                      )
                                    : null,
                              ),

                              child: ListTile(

                                contentPadding: const EdgeInsets.all(AppDimensions.paddingMd),



                                leading: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? AppColors.primary
                                        : AppColors.primary.withOpacity(0.1),
                                    borderRadius: AppDimensions.borderRadiusSm,
                                  ),
                                  child: Center(
                                    child: Text(
                                      member.name[0],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: selected
                                            ? AppColors.card
                                            : AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ),



                                title: Row(
                                  children: [
                                    Text(
                                      member.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    if (selected) ...[
                                      const SizedBox(width: AppDimensions.paddingSm),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius: AppDimensions.borderRadiusSm,
                                        ),
                                        child: const Text(
                                          "Editing",
                                          style: TextStyle(
                                            color: AppColors.card,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),



                                subtitle: Text(
                                  state.splitType == SplitType.equal
                                      ? "Equal share • Rs ${perPerson.toStringAsFixed(2)}"
                                      : "Tap to set custom amount",
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),




                                trailing:

                                    GestureDetector(

                                  onTap:(){

                                    HapticFeedback.lightImpact();

                                    if(state.splitType ==
                                        SplitType.custom){

                                      context
                                          .read<
                                              GroupExpenseCubit>()
                                          .setCalculatorOwnerForMember(
                                            member.id,
                                          );


                                      sheetController
                                          .animateTo(

                                        0.65,

                                        duration:
                                            const Duration(
                                              milliseconds: 300,
                                            ),

                                        curve:
                                            Curves.easeOut,

                                      );

                                    }

                                  },

                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: 100,
                                    padding: const EdgeInsets.all(AppDimensions.paddingMd),
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? AppColors.primary.withOpacity(0.1)
                                          : memberShare > 0
                                              ? AppColors.success.withOpacity(0.1)
                                              : AppColors.background,
                                      borderRadius: AppDimensions.borderRadiusSm,
                                      border: Border.all(
                                        color: selected
                                            ? AppColors.primary
                                            : memberShare > 0
                                                ? AppColors.success.withOpacity(0.3)
                                                : AppColors.border,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Rs ${memberShare.toStringAsFixed(0)}",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color: selected
                                                ? AppColors.primary
                                                : memberShare > 0
                                                    ? AppColors.success
                                                    : AppColors.textPrimary,
                                          ),
                                        ),
                                        // if (state.splitType == SplitType.custom && !selected)
                                        //   const Text(
                                        //     "Tap",
                                        //     style: TextStyle(
                                        //       fontSize: 10,
                                        //       color: AppColors.textSecondary,
                                        //     ),
                                        //   ),
                                      ],
                                    ),
                                  ),
                                ),

                              ),

                            ),
                          ),
                        );

                      },

                    ),
SizedBox(
                      height: 300,
                    )
                  ],
                ),
              ),




              //
              // DRAGGABLE CALCULATOR
              //
              DraggableScrollableSheet(

                controller:
                    sheetController,


                initialChildSize:
                    0.1,


                minChildSize:
                    0.1,


                maxChildSize:
                    0.55,


                builder:
                    (context,controller){


                  return Container(

                    decoration:  BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                      color: AppColors.card,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withAlpha(20),
                          blurRadius: 24,
                          offset: const Offset(0, -8),
                        ),
                      ],
                    ),



                    child:
                        ListView(

                      controller:
                          controller,


                      children: [


                        const SizedBox(
                          height: AppDimensions.paddingSm,
                        ),



                        Center(

                          child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              borderRadius: AppDimensions.borderRadiusSm,
                              color: AppColors.border,
                            ),
                          ),
                        ),




                        const SizedBox(
                          height: AppDimensions.paddingSm,
                        ),


                        // Header with close button
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingLg,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                state.selectedMemberId != null
                                    ? "Editing: ${state.members.firstWhere((m) => m.id == state.selectedMemberId).name}"
                                    : "Set Total Amount",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  sheetController.animateTo(
                                    _isSheetExpanded ? 0.06 : 0.55                    ,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOut,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(AppDimensions.paddingSm),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: AppDimensions.borderRadiusSm,
                                  ),
                                  child: Icon(
                                    _isSheetExpanded
                                        ? Icons.keyboard_arrow_down_rounded
                                        : Icons.keyboard_arrow_up_rounded,
                                    color: AppColors.textSecondary,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),



                        const SizedBox(
                          height: AppDimensions.paddingSm,
                        ),




                        BlocBuilder<
                            CalculatorCubit,
                            CalculatorState>(


                          builder:
                              (context,calc){


                            return Padding(

                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: AppDimensions.paddingXl,
                              ),


                              child:
                                  Text(

                                calc.display,

                                textAlign:
                                    TextAlign.right,

                                  style:
                                      const TextStyle(

                                    fontSize: 28,

                                  fontWeight:
                                      FontWeight.bold,

                                  color: AppColors.textPrimary,

                                ),

                              ),
                            );

                          },

                        ),




                        const SizedBox(
                          height: AppDimensions.paddingSm,
                        ),




                        CalculatorKeypad(

                          onKeyPressed: (key) {
                            HapticFeedback.lightImpact();
                            context.read<CalculatorCubit>().pressKey(key);
                          },


                          onBackspace: () {
                            HapticFeedback.lightImpact();
                            context.read<CalculatorCubit>().backspace();
                          },


                          onClear: () {
                            HapticFeedback.mediumImpact();
                            context.read<CalculatorCubit>().clear();
                          },


                          onDone:(){

                            HapticFeedback.heavyImpact();

                            context
                                .read<
                                    GroupExpenseCubit>()
                                .applyCalculatorValue(

                                  context
                                      .read<
                                          CalculatorCubit>()
                                      .state
                                      .display,

                                );

                            // Close the bottom sheet
                            sheetController.animateTo(
                              0.06,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );

                            // Show confirmation
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  state.selectedMemberId != null
                                      ? "Amount updated"
                                      : "Total amount set to Rs ${context.read<CalculatorCubit>().state.display}",
                                ),
                                backgroundColor: AppColors.success,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppDimensions.borderRadiusSm,
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );

                          },

                        ),

                      ],
                    ),
                  );

                },
              ),

            ],
          );

        },
      ),
    );
  }




  Widget _amountCard(
      BuildContext context,
      GroupExpenseState state,
      ){

    return GestureDetector(

      onTap:(){

        HapticFeedback.mediumImpact();

        context
            .read<GroupExpenseCubit>()
            .setCalculatorOwnerForTotal();

        sheetController.animateTo(
          0.65,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );

      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppDimensions.paddingXl),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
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
        child: BlocBuilder<
            CalculatorCubit,
            CalculatorState>(


          builder:
              (context,calc){


            return Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,


              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Amount",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.card.withOpacity(0.8),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.card.withOpacity(0.2),
                        borderRadius: AppDimensions.borderRadiusSm,
                      ),
                      child: Text(
                        "Tap to edit",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.card.withOpacity(0.9),
                        ),
                      ),
                    ),
                  ],
                ),


                const SizedBox(
                  height: AppDimensions.paddingMd,
                ),


                Text(

                  "Rs ${calc.display}",

                  style:
                      const TextStyle(

                    fontSize: 36,

                    fontWeight:
                        FontWeight.bold,

                    color: AppColors.card,

                  ),

                ),

                const SizedBox(
                  height: AppDimensions.paddingSm,
                ),

                if (state.members.isNotEmpty)
                  Text(
                    "Rs ${(double.tryParse(calc.display) ?? 0) / state.members.length} per person",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.card.withOpacity(0.8),
                    ),
                  ),

              ],
            );

          },

        ),
      ),
    );

  }




  Widget _splitSelector(
      BuildContext context,
      GroupExpenseState state,
      ){

    return Container(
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
                      Icons.equalizer_rounded,
                      size: 18,
                      color: state.splitType == SplitType.equal
                          ? AppColors.card
                          : AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppDimensions.paddingSm),
                    const Text('Equal'),
                  ],
                ),
                selected: state.splitType == SplitType.equal,
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.transparent,
                labelStyle: TextStyle(
                  color: state.splitType == SplitType.equal
                      ? AppColors.card
                      : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: AppDimensions.borderRadiusSm,
                ),
                onSelected: (value) {
                  HapticFeedback.lightImpact();
                  context.read<GroupExpenseCubit>().changeSplitType(SplitType.equal);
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
                      Icons.tune_rounded,
                      size: 18,
                      color: state.splitType == SplitType.custom
                          ? AppColors.card
                          : AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppDimensions.paddingSm),
                    const Text('Custom'),
                  ],
                ),
                selected: state.splitType == SplitType.custom,
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.transparent,
                labelStyle: TextStyle(
                  color: state.splitType == SplitType.custom
                      ? AppColors.card
                      : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: AppDimensions.borderRadiusSm,
                ),
                onSelected: (value) {
                  HapticFeedback.lightImpact();
                  context.read<GroupExpenseCubit>().changeSplitType(SplitType.custom);
                },
              ),
            ),
          ),
        ],
      ),
    );

  }


  void _showInfoBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppDimensions.paddingXl),
        decoration: const BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  borderRadius: AppDimensions.borderRadiusSm,
                  color: AppColors.border,
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            const Text(
              "How to use",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            _buildInfoItem(
              icon: Icons.touch_app_rounded,
              title: "Set Total Amount",
              description: "Tap the green card to set the total expense amount",
            ),
            _buildInfoItem(
              icon: Icons.equalizer_rounded,
              title: "Equal Split",
              description: "Amount is divided equally among all members",
            ),
            _buildInfoItem(
              icon: Icons.tune_rounded,
              title: "Custom Split",
              description: "Tap on a member to set their individual amount",
            ),
            const SizedBox(height: AppDimensions.paddingLg),
          ],
        ),
      ),
    );
  }


  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.paddingMd),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingSm),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: AppDimensions.borderRadiusSm,
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
