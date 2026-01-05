import 'package:flutter/material.dart';
import '../../../../core/app_theme.dart';

class BenefitsSection extends StatelessWidget {
  const BenefitsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final benefits = [
      {
        'icon': Icons.self_improvement,
        'title': 'Kesehatan Pencernaan',
        'description':
            'Kandungan probiotik dan serat alami pada Soybloom membantu menjaga keseimbangan sistem pencernaan dan mendukung kesehatan usus. Konsumsi rutin dapat membantu meningkatkan penyerapan nutrisi dan menjaga kenyamanan pencernaan.',
        'color': const Color(0xFF8BC34A),
      },
      {
        'icon': Icons.fitness_center,
        'title': 'Metabolisme & Protein',
        'description':
            'Protein nabati dari susu kedelai berperan dalam mendukung metabolisme tubuh dan membantu memenuhi kebutuhan protein harian. Chia seed membantu memberikan rasa kenyang lebih lama, sehingga baik untuk pengaturan pola makan.',
        'color': const Color(0xFFFF7043),
      },
      {
        'icon': Icons.favorite,
        'title': 'Kesehatan Jantung',
        'description':
            'Omega-3 dari chia seed dan antioksidan dari kedelai serta kismis berkontribusi dalam menjaga kesehatan jantung dan melindungi sel tubuh dari radikal bebas.',
        'color': const Color(0xFFE91E63),
      },
      {
        'icon': Icons.bolt,
        'title': 'Energi Alami',
        'description':
            'Kandungan energi alami dari kismis membantu tubuh tetap aktif tanpa ketergantungan pada gula tambahan. Sempurna untuk memulai hari atau sebagai camilan sehat.',
        'color': const Color(0xFFFFB300),
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      decoration: BoxDecoration(
        color: AppTheme.darkBrown,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
        ),
      ),
      child: Column(
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              '💚 Manfaat Kebaikan',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.creamyWhite,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Mengapa Memilih Soybloom?',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppTheme.creamyWhite,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40),

          // Benefits Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth > 800;

              if (isDesktop) {
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildBenefitCard(context, benefits[0]),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _buildBenefitCard(context, benefits[1]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildBenefitCard(context, benefits[2]),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _buildBenefitCard(context, benefits[3]),
                        ),
                      ],
                    ),
                  ],
                );
              } else {
                return Column(
                  children: benefits
                      .map(
                        (benefit) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _buildBenefitCard(context, benefit),
                        ),
                      )
                      .toList(),
                );
              }
            },
          ),
          const SizedBox(height: 40),

          // Conclusion Box
          Container(
            constraints: const BoxConstraints(maxWidth: 800),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.peachBackground.withOpacity(0.2),
                  AppTheme.brownAccent.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.peachBackground.withOpacity(0.3),
              ),
            ),
            child: Column(
              children: [
                Icon(Icons.eco, color: AppTheme.peachBackground, size: 40),
                const SizedBox(height: 16),
                Text(
                  'Pilihan Yogurt Nabati Terbaik',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.creamyWhite,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Secara keseluruhan, Soybloom ChiaRaisin Yogurt merupakan pilihan yogurt nabati yang mendukung gaya hidup sehat, seimbang, dan berkelanjutan, sekaligus memberikan rasa yang nikmat dan manfaat nyata bagi tubuh.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.creamyWhite.withOpacity(0.85),
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitCard(BuildContext context, Map<String, dynamic> benefit) {
    final color = benefit['color'] as Color;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(benefit['icon'], color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  benefit['title'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.creamyWhite,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  benefit['description'],
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.creamyWhite.withOpacity(0.75),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
