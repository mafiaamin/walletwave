import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:walletwave/main.dart';
import 'package:walletwave/widgets/balance_card.dart';
import 'package:walletwave/widgets/transaction_details_sheet.dart';
import 'package:walletwave/widgets/transaction_tile.dart';

void main() {
  testWidgets(
    'DashboardScreen renders savings rate, opens details, and confirms delete',
    (WidgetTester tester) async {
      await tester.pumpWidget(const WalletWaveApp());
      await tester.pumpAndSettle();

      expect(find.text('WalletWave'), findsOneWidget);
      expect(find.byType(BalanceCard), findsOneWidget);
      expect(find.text('PKR 179,850'), findsOneWidget);
      expect(find.text('Savings 78.2%'), findsOneWidget);
      expect(find.text('Recent Transactions'), findsOneWidget);
      expect(find.byType(ListView), findsWidgets);
      expect(find.byType(TransactionTile), findsWidgets);

      // Tap first transaction ("Monthly Tech Salary") to open reusable details sheet.
      await tester.tap(find.text('Monthly Tech Salary').first);
      await tester.pumpAndSettle();

      expect(find.byType(TransactionDetailsSheet), findsOneWidget);
      expect(find.text('Delete Transaction'), findsOneWidget);

      // Trigger delete confirmation dialog and cancel first.
      await tester.tap(find.text('Delete Transaction'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(TransactionDetailsSheet), findsOneWidget);

      // Confirm deletion and verify totals update immediately.
      await tester.tap(find.text('Delete Transaction'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.byType(TransactionDetailsSheet), findsNothing);
      expect(find.text('-PKR 5,150'), findsOneWidget);
    },
  );
}
