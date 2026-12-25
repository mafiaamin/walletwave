import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_app_bar.dart';

/// Application preferences overview screen.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Settings',
        subtitle: 'App preferences',
        leadingIcon: Icons.settings_outlined,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: const <Widget>[
            _SettingsTile(
              icon: Icons.currency_exchange_rounded,
              title: 'Currency',
              value: 'Pakistani Rupee (PKR)',
            ),
            SizedBox(height: 10),
            _SettingsTile(
              icon: Icons.dark_mode_outlined,
              title: 'Appearance',
              value: 'Obsidian Dark',
            ),
            SizedBox(height: 10),
            _SettingsTile(
              icon: Icons.info_outline_rounded,
              title: 'Version',
              value: 'WalletWave v1.0.0 (Week 1)',
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.graphite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: AppColors.champagneGold, size: 22),
          const SizedBox(width: 14),
          Expanded(flex: 2, child: Text(title, style: textTheme.titleMedium)),
          const SizedBox(width: 12),
          Flexible(
            flex: 3,
            child: Text(
              value,
              style: textTheme.bodyMedium,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
