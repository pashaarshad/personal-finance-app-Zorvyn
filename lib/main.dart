
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/theme/theme_provider.dart';
import 'package:myapp/src/theme/app_theme.dart';
import 'package:myapp/src/features/transactions/transaction_provider.dart';
import 'package:myapp/src/features/goals/savings_goal_provider.dart';
import 'package:myapp/src/routing/app_router.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => TransactionProvider()),
        ChangeNotifierProvider(create: (context) => SavingsGoalProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp.router(
          title: 'Personal Finance Companion',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          routerConfig: router,
        );
      },
    );
  }
}
