# WalletWave

A luxury dark-first Personal Finance & Smart Budget Tracker built with **Flutter**, **Dart**, **Provider**, and **`intl`** for the SkillMe Internship Week 1 milestone.

## Week 1 Highlights

- **Transaction Model:** Structured `Transaction` entity with `title`, `amount`, `category`, `date`, and `isExpense`.
- **Sample Financial Feed:** 8 realistic Pakistani Rupee (PKR) transactions loaded in `TransactionProvider`.
- **Live Calculations:** Dynamic `totalBalance`, `totalIncome`, `totalExpenses`, and zero-safe `savingsRate`.
- **Interactive UI:** Reusable `TransactionTile`, `BalanceCard`, `SummaryCard`, `CustomAppBar`, and shared `TransactionDetailsSheet` with confirmed deletion.
- **PKR Formatting:** Localized currency and date formatting via `intl`.

## Design System

| Role | Color | Hex |
| --- | --- | --- |
| Background | Obsidian | `#0B0F14` |
| Cards & Surfaces | Graphite | `#151C24` |
| Premium Highlights & FAB | Champagne Gold | `#D8C3A5` |
| Primary Text | Pearl White | `#F4F7FA` |
| Income | Emerald Green | `#35C991` |
| Expenses | Coral Red | `#FF6B70` |

## Project Structure

```text
lib/
├── screens/
│   ├── home_screen.dart
│   ├── dashboard/
│   │   └── dashboard_screen.dart
│   ├── planning/
│   │   └── planning_screen.dart
│   ├── transactions/
│   │   ├── transactions_screen.dart
│   │   └── add_transaction_screen.dart
│   ├── budgets/
│   │   └── budgets_screen.dart
│   ├── analytics/
│   │   └── analytics_screen.dart
│   └── settings/
│       └── settings_screen.dart
├── widgets/
│   ├── balance_card.dart
│   ├── transaction_tile.dart
│   ├── transaction_details_sheet.dart
│   ├── summary_card.dart
│   └── custom_app_bar.dart
├── models/
│   └── transaction.dart
├── providers/
│   └── transaction_provider.dart
├── utils/
│   ├── app_theme.dart
│   ├── app_colors.dart
│   └── currency_formatter.dart
└── main.dart
```

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Screenshots

> Add device screenshots inside `docs/screenshots/` and link them below once captured.

| Dashboard                                     | Activity                                        | Add Transaction                                           |
|-----------------------------------------------|-------------------------------------------------|-----------------------------------------------------------|
| ![Dashboard](docs/screenshots/dashboard.jpeg) | ![Activity](docs/screenshots/activity.jpeg)     | ![Add Transaction](docs/screenshots/add-transaction.jpeg) |