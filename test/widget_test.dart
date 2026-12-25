import 'package:flutter_test/flutter_test.dart';
import 'package:walletwave/main.dart';

void main() {
  testWidgets('WalletWaveApp launches HomeScreen smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WalletWaveApp());
    await tester.pumpAndSettle();

    expect(find.text('WalletWave'), findsOneWidget);
    expect(find.text('Total Balance'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
  });
}
