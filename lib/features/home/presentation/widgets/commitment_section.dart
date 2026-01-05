import 'package:flutter/material.dart';
import '../../../../core/app_theme.dart';

class CommitmentSection extends StatelessWidget {
  const CommitmentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildBadge(context, Icons.spa, '100% Nabati'),
              _buildBadge(context, Icons.no_food, 'Tanpa Pengawet'),
              _buildBadge(context, Icons.qr_code, 'Transparan'),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'Komitmen Kami untuk Kesehatan Anda',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontStyle: FontStyle.italic,
              color: AppTheme.darkBrown.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 36, color: AppTheme.darkBrown),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.darkBrown,
          ),
        ),
      ],
    );
  }
}
