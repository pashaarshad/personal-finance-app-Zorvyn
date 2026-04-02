
import 'package:go_router/go_router.dart';
import 'package:myapp/src/app/main_screen.dart';
import 'package:myapp/src/features/dashboard/dashboard_screen.dart';
import 'package:myapp/src/features/transactions/transaction_list_screen.dart';
import 'package:myapp/src/features/goals/savings_goal_screen.dart';
import 'package:myapp/src/features/insights/insights_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainScreen(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/transactions',
          builder: (context, state) => const TransactionListScreen(),
        ),
        GoRoute(
          path: '/goals',
          builder: (context, state) => const SavingsGoalScreen(),
        ),
        GoRoute(
          path: '/insights',
          builder: (context, state) => const InsightsScreen(),
        ),
      ],
    ),
  ],
);
