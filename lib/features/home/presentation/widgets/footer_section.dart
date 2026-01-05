import 'package:flutter/material.dart';
import '../../../../core/app_theme.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      color: AppTheme.darkBrown,
      child: Column(
        children: [
          // Logo
          Image.asset('assets/images/logo.png', height: 60),
          const SizedBox(height: 16),
          Text(
            '© 2026 Soybloom ChiaRaisin Yogurt',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppTheme.peachBackground),
          ),
          const SizedBox(height: 8),
          Text(
            'Bangga Buatan Indonesia',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.peachBackground.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
