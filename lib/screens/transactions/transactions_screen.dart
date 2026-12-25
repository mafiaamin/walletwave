import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/transaction.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/transaction_details_sheet.dart';
import '../../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

enum _TransactionFilter { all, income, expenses }

/// Displays the full filterable list of transactions using [ListView.builder].
class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  _TransactionFilter _filter = _TransactionFilter.all;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final allTransactions = context.watch<TransactionProvider>().transactions;
    final filtered = _applyFilter(allTransactions);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Transactions',
        subtitle: '${filtered.length} entries',
        leadingIcon: Icons.receipt_long_rounded,
        actions: <Widget>[
          IconButton(
            tooltip: 'Add Transaction',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AddTransactionScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add_rounded, color: AppColors.champagneGold),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  _buildFilterChip('All', _TransactionFilter.all),
                  _buildFilterChip('Income', _TransactionFilter.income),
                  _buildFilterChip('Expenses', _TransactionFilter.expenses),
                ],
              ),
              const SizedBox(height: 14),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: AppColors.graphite,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColors.borderSubtle,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.receipt_long_outlined,
                                  color: AppColors.textSecondary,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No matching transactions.',
                                style: textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 88),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final transaction = filtered[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index == filtered.length - 1 ? 0 : 10,
                            ),
                            child: TransactionTile(
                              transaction: transaction,
                              onTap: () => TransactionDetailsSheet.show(
                                context,
                                transaction,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Transaction> _applyFilter(List<Transaction> items) {
    switch (_filter) {
      case _TransactionFilter.all:
        return items;
      case _TransactionFilter.income:
        return items.where((tx) => !tx.isExpense).toList();
      case _TransactionFilter.expenses:
        return items.where((tx) => tx.isExpense).toList();
    }
  }

  Widget _buildFilterChip(String label, _TransactionFilter value) {
    final isSelected = _filter == value;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: AppColors.champagneGold.withValues(alpha: 0.2),
      backgroundColor: AppColors.graphite,
      side: BorderSide(
        color: isSelected ? AppColors.champagneGold : AppColors.borderSubtle,
      ),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.champagneGold : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
      ),
      onSelected: (_) => setState(() => _filter = value),
    );
  }
}
