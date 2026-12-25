import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:walletwave/models/transaction.dart';
import 'package:walletwave/providers/transaction_provider.dart';
import 'package:walletwave/screens/analytics/analytics_screen.dart';
import 'package:walletwave/screens/budgets/budgets_screen.dart';
import 'package:walletwave/screens/home_screen.dart';
import 'package:walletwave/screens/transactions/add_transaction_screen.dart';
import 'package:walletwave/utils/app_theme.dart';
import 'package:walletwave/widgets/transaction_details_sheet.dart';

Widget _buildTestApp({
  required double textScale,
  TransactionProvider? provider,
}) {
  return ChangeNotifierProvider<TransactionProvider>(
    create: (_) => provider ?? TransactionProvider(),
    child: MaterialApp(
      theme: AppTheme.darkTheme,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const HomeScreen(),
    ),
  );
}

Future<void> _setSurface(WidgetTester tester, Size size) async {
  await tester.binding.setSurfaceSize(size);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() async {
    await tester.binding.setSurfaceSize(null);
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  group('Responsive layout checks without overflow', () {
    for (final config in <({String name, Size size, double scale})>[
      (name: '320x640 at 1.0x', size: const Size(320, 640), scale: 1.0),
      (name: '360x720 at 1.3x', size: const Size(360, 720), scale: 1.3),
    ]) {
      testWidgets('All tabs and sub-screens render cleanly on ${config.name}', (
        WidgetTester tester,
      ) async {
        final provider = TransactionProvider()
          ..addTransaction(
            Transaction(
              id: 'stress-1',
              title:
                  'Very Long Quarterly Consulting Invoice Settlement Description',
              amount: 12500000.50,
              category: 'Freelance',
              date: DateTime.now(),
              isExpense: false,
            ),
          );

        await _setSurface(tester, config.size);
        await tester.pumpWidget(
          _buildTestApp(textScale: config.scale, provider: provider),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Open transaction details sheet for long title + large amount.
        final stressTitle = find
            .text(
              'Very Long Quarterly Consulting Invoice Settlement Description',
            )
            .first;
        await tester.ensureVisible(stressTitle);
        await tester.pumpAndSettle();
        await tester.tap(stressTitle);
        await tester.pumpAndSettle();
        expect(find.byType(TransactionDetailsSheet), findsOneWidget);
        expect(tester.takeException(), isNull);
        Navigator.of(
          tester.element(find.byType(TransactionDetailsSheet)),
        ).pop();
        await tester.pumpAndSettle();

        // Open AddTransactionScreen from FAB and toggle Expense/Income.
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        expect(find.byType(AddTransactionScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Income'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.pageBack();
        await tester.pumpAndSettle();

        // Activity (Transactions) tab.
        await tester.tap(find.text('Activity'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Planning tab -> Monthly Budgets -> Spending Analytics.
        await tester.tap(find.text('Planning'));
        await tester.pumpAndSettle();
        expect(find.text('Monthly Budgets'), findsOneWidget);
        expect(find.text('Spending Analytics'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Monthly Budgets'));
        await tester.pumpAndSettle();
        expect(find.byType(BudgetsScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pageBack();
        await tester.pumpAndSettle();

        await tester.tap(find.text('Spending Analytics'));
        await tester.pumpAndSettle();
        expect(find.byType(AnalyticsScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pageBack();
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Upcoming Planning Suite'),
          200,
          scrollable: find
              .descendant(
                of: find.byType(ListView),
                matching: find.byType(Scrollable),
              )
              .last,
        );
        await tester.pumpAndSettle();
        expect(find.text('Upcoming Planning Suite'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Analytics tab.
        await tester.tap(find.text('Analytics'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Settings tab.
        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });
}
