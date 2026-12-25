import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/transaction_provider.dart';
import '../../utils/app_colors.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/summary_card.dart';
import '../../widgets/transaction_details_sheet.dart';
import '../../widgets/transaction_tile.dart';

/// Primary Week 1 dashboard displaying balance, totals, and recent transactions.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, this.onViewAllTransactions});

  final VoidCallback? onViewAllTransactions;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final provider = context.watch<TransactionProvider>();
    final transactions = provider.transactions;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'WalletWave',
        subtitle: 'Personal Finance',
        leadingIcon: Icons.account_balance_wallet_rounded,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              BalanceCard(
                totalBalance: provider.totalBalance,
                transactionCount: transactions.length,
                savingsRate: provider.savingsRate,
                hasIncome: provider.totalIncome > 0,
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackVertically =
                      constraints.maxWidth < 300 ||
                      MediaQuery.textScalerOf(context).scale(1) > 1.35;
                  final incomeCard = SummaryCard(
                    label: 'Income',
                    amount: provider.totalIncome,
                    accentColor: AppColors.emeraldGreen,
                    icon: Icons.south_west_rounded,
                  );
                  final expensesCard = SummaryCard(
                    label: 'Expenses',
                    amount: provider.totalExpenses,
                    accentColor: AppColors.coralRed,
                    icon: Icons.north_east_rounded,
                  );

                  if (stackVertically) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        incomeCard,
                        const SizedBox(height: 12),
                        expensesCard,
                      ],
                    );
                  }

                  return Row(
                    children: <Widget>[
                      Expanded(child: incomeCard),
                      const SizedBox(width: 12),
                      Expanded(child: expensesCard),
                    ],
                  );
                },
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      'Recent Transactions',
                      style: textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (onViewAllTransactions != null)
                    TextButton(
                      onPressed: onViewAllTransactions,
                      child: const Text(
                        'View All',
                        style: TextStyle(color: AppColors.champagneGold),
                      ),
                    )
                  else
                    Text(
                      '${transactions.length} items',
                      style: textTheme.labelMedium,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              if (transactions.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No transactions recorded yet.',
                      style: textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = transactions[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == transactions.length - 1 ? 0 : 10,
                      ),
                      child: TransactionTile(
                        transaction: transaction,
                        onTap: () =>
                            TransactionDetailsSheet.show(context, transaction),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
