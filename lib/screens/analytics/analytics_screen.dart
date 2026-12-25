import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_app_bar.dart';

/// Placeholder screen reserved for upcoming income and expense analytics.
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Analytics',
        subtitle: 'Insights & trends',
        leadingIcon: Icons.insights_rounded,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.emeraldGreen.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: AppColors.emeraldGreen.withValues(alpha: 0.3),
                      ),
                    ),
                    child: const Icon(
                      Icons.insights_rounded,
                      color: AppColors.emeraldGreen,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldGreen.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.emeraldGreen.withValues(alpha: 0.28),
                      ),
                    ),
                    child: Text(
                      'Upcoming',
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.emeraldGreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Analytics Coming Soon',
                    style: textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Visual category breakdowns and monthly cash-flow charts are planned next.',
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
