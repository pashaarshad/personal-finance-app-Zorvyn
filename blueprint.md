# Personal Finance Companion - Blueprint

## Overview

This document outlines the design and features of the Personal Finance Companion, a Flutter application designed to help users manage their finances effectively.

## Style, Design, and Features

### Initial Version

*   **Theming**: The app uses a modern, customizable theme with support for both light and dark modes. It utilizes the `google_fonts` package for typography.
*   **Data Models**: The app defines data models for `Transaction`, `SavingsGoal`, and `UserProfile`.
*   **State Management**: The app uses the `provider` package for state management, with dedicated providers for `ThemeProvider`, `TransactionProvider`, and `SavingsGoalProvider`.
*   **Routing**: The app uses the `go_router` package for declarative routing, with a `ShellRoute` to maintain a consistent bottom navigation bar across the main screens.
*   **UI Components**:
    *   **Dashboard**: Displays a summary of the user's finances, including current balance, income vs. expenses, and savings goal progress. It features a bar chart from the `fl_chart` package to visualize weekly spending.
    *   **Transaction List**: Shows a list of all transactions and allows users to add new transactions.
    *   **Savings Goal**: Displays the user's savings goal and their progress towards it.
    *   **Insights**: Provides a pie chart from the `fl_chart` package to visualize spending by category.
    *   **Bottom Navigation**: A bottom navigation bar provides easy access to the main screens of the app.

### Current Version (as of this blueprint)

The current version of the app includes all the features from the initial version and is fully functional.

## Current Plan

The current plan is to continue to enhance the app with new features and improvements as requested.
