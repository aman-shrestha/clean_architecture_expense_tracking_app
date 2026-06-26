import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/di/injection_container.dart';
import '../../features/calculator/cubit/calculator_cubit.dart';
import '../../features/group_expense/cubit/group_expense_cubit.dart';
import '../../features/group_expense/view/group_expense_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/party_transaction/view/party_transaction_page.dart';
import '../../features/personal_expense/cubit/expense_cubit.dart';
import '../../features/personal_expense/view/add_expense_page.dart';
import '../../features/personal_expense/view/personal_expense_page.dart';
import 'app_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomePage(),
    ),

    GoRoute(
      path: AppRoutes.partyTransaction,
      builder: (context, state) =>
          const PartyTransactionPage(),
    ),

    GoRoute(
      path: AppRoutes.personalExpense,
      builder: (context, state) {
        return BlocProvider(
          create: (_) => sl<ExpenseCubit>(),
          child: const PersonalExpensePage(),
        );
      },
    ),

   GoRoute(
  path: AppRoutes.addExpense,
  builder: (context, state) {
    final expenseCubit =
        state.extra as ExpenseCubit;

    return MultiBlocProvider(
      providers: [

        BlocProvider.value(
          value: expenseCubit,
        ),

        BlocProvider(
          create: (_) => sl<CalculatorCubit>(),
        ),

      ],
      child: const AddExpensePage(),
    );
  },
),
GoRoute(
  path: AppRoutes.groupExpense,
  builder: (context, state) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<GroupExpenseCubit>(),
        ),
        BlocProvider(
          create: (_) => sl<CalculatorCubit>(),
        ),
      ],
      child: const GroupExpensePage(),
    );
  },
),
  ],
);