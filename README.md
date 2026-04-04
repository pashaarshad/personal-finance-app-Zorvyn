# FinFlow - Personal Finance Companion 💰

A premium, polished personal finance companion mobile app built with Flutter for the Zorvyn internship assignment. FinFlow helps users understand their daily money habits in a simple, engaging, and beautiful way.

## Features ✨
- **Home Dashboard:** Clear summary of your balance, total income, total expenses, recent transactions, and goal progress.
- **Transaction Tracking:** Easily add, view, edit, and delete transactions. Grouped by day, visually distinct categories and indicators.
- **Goal System:** A dynamic feature to encourage savings. Create targets, fund them over time, and see animated visual progress!
- **Rich Insights:** Interactive donut charts for category breakdown, line charts for monthly trends, and weekly comparisons.
- **Search & Filters:** Real-time search by notes/amount and category filter chips to drill down into expenses.
- **Clean Architecture & UI/UX:** Built with "Glassmorphism" UI patterns, custom animated counters, shimmer loaders, interactive charts, Dark-mode first design, and slick splash screens.
- **Data Persistence:** Offline-first architecture using local `Hive` NoSQL database ensuring privacy and speed.

## Technology Stack 🛠️
- **Framework:** Flutter (ver: 3.35+)
- **Language:** Dart
- **State Management:** `provider`
- **Local Storage:** `hive` & `hive_flutter`
- **Charts:** `fl_chart`
- **Animations:** Custom Flutter AnimationControllers, slidable components

## Getting Started 🚀

1. Ensure Flutter is installed on your machine (`flutter doctor`).
2. Run `flutter pub get` from the root directory.
3. Run `flutter run` or `flutter run -d chrome`.

*Demo Note:* The app has been programmed to seed beautiful sample transactions and goals on the very first launch so you can natively test out the UI and charts without manually entering 10+ expenses.

## Design Highlights 🎨
- Beautiful custom deep dark theme: `#0D0D0D` main base with Emerald/Teal `#00BFA6` highlights.
- Soft gradients on Glass cards with image filter blurs giving elements depth against the black layout.
- Outfit font paired elegantly with emojis across categories and transactions for an inviting daily use application.

Made with ❤️ by Arshad Pasha
