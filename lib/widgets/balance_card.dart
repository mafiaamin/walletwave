import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/currency_formatter.dart';

/// Hero balance card displaying net PKR balance and dynamic savings rate.
class BalanceCard extends StatelessWidget {
  const BalanceCard({
    super.key,
    required this.totalBalance,
    required this.transactionCount,
    required this.savingsRate,
    required this.hasIncome,
  });

  final double totalBalance;
  final int transactionCount;
  final double savingsRate;
  final bool hasIncome;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final savingsColor = !hasIncome
        ? AppColors.textSecondary
        : savingsRate >= 0
        ? AppColors.emeraldGreen
        : AppColors.coralRed;
    final savingsLabel = hasIncome
        ? 'Savings ${savingsRate.toStringAsFixed(1)}%'
        : 'Savings 0.0%';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppColors.graphiteElevated, AppColors.graphite],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.champagneGold.withValues(alpha: 0.32),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  'Total Balance',
                  style: textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.champagneGold.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.champagneGold.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'PKR',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.champagneGold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            layoutBuilder: (currentChild, previousChildren) {
              return Stack(
                alignment: Alignment.centerLeft,
                children: <Widget>[...previousChildren, ?currentChild],
              );
            },
            child: FittedBox(
              key: ValueKey<double>(totalBalance),
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                CurrencyFormatter.formatPkr(totalBalance),
                style: textTheme.displaySmall,
                maxLines: 1,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Icon(
                    Icons.verified_outlined,
                    size: 15,
                    color: AppColors.champagneGold,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$transactionCount transactions',
                    style: textTheme.labelMedium,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: savingsColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: savingsColor.withValues(alpha: 0.28),
                  ),
                ),
                child: Text(
                  savingsLabel,
                  style: textTheme.labelSmall?.copyWith(color: savingsColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
