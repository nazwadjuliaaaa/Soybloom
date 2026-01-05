import 'package:flutter/material.dart';
import '../../../../core/app_theme.dart';

class IngredientsSection extends StatelessWidget {
  const IngredientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ingredients = [
      {
        'name': 'Susu Kedelai',
        'image': 'assets/images/soy.png',
        'subtitle': 'Bahan Utama',
        'description':
            'Susu kedelai merupakan bahan utama yang digunakan sebagai dasar yogurt. Dipilih karena kaya akan protein nabati, bebas laktosa, dan lebih mudah dicerna. Kandungan isoflavon di dalamnya berperan sebagai antioksidan alami yang mendukung kesehatan jantung.',
        'benefits': ['Protein Nabati', 'Bebas Laktosa', 'Antioksidan Alami'],
      },
      {
        'name': 'Chia Seed',
        'image': 'assets/images/chia.png',
        'subtitle': 'Super Seed',
        'description':
            'Chia seed ditambahkan sebagai sumber serat dan omega-3. Biji chia memiliki kemampuan menyerap cairan sehingga membantu membentuk tekstur yogurt yang lebih kental secara alami. Kandungan mineral seperti kalsium dan magnesium mendukung kesehatan tulang.',
        'benefits': ['Omega-3', 'Serat Tinggi', 'Kalsium & Magnesium'],
      },
      {
        'name': 'Kismis Alami',
        'image': 'assets/images/raisin.png',
        'subtitle': 'Pemanis Alami',
        'description':
            'Kismis alami digunakan sebagai pemanis alami untuk memberikan rasa manis yang seimbang tanpa tambahan pemanis buatan berlebihan. Mengandung gula alami, serat, serta mineral penting seperti zat besi dan kalium yang mendukung energi harian.',
        'benefits': ['Gula Alami', 'Zat Besi', 'Kalium'],
      },
      {
        'name': 'Kultur Yogurt',
        'image': null,
        'subtitle': 'Probiotik Aktif',
        'description':
            'Kultur yogurt (probiotik) berfungsi sebagai agen fermentasi dan sumber bakteri baik. Kultur ini membantu menciptakan rasa dan tekstur khas yogurt sekaligus memberikan manfaat bagi kesehatan pencernaan.',
        'benefits': ['Probiotik', 'Fermentasi Alami', 'Kesehatan Usus'],
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.peachBackground,
            AppTheme.peachBackground.withOpacity(0.7),
          ],
        ),
      ),
      child: Column(
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.7),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              '🧾 Bahan Pilihan',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.darkBrown,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Kualitas Terbaik untuk Anda',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppTheme.darkBrown,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              'Seluruh bahan dipilih dengan standar kualitas tinggi dan diproses secara higienis untuk menjaga keamanan dan mutu produk.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.darkBrown.withOpacity(0.7),
              ),
            ),
          ),
          const SizedBox(height: 40),

          // Ingredients Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth > 900;
              final isTablet = constraints.maxWidth > 600;

              if (isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: ingredients
                      .map(
                        (item) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: _buildIngredientCard(context, item),
                          ),
                        ),
                      )
                      .toList(),
                );
              } else {
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: ingredients
                      .map(
                        (item) => SizedBox(
                          width: isTablet
                              ? (constraints.maxWidth - 48) / 2
                              : constraints.maxWidth,
                          child: _buildIngredientCard(context, item),
                        ),
                      )
                      .toList(),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientCard(BuildContext context, Map<String, dynamic> item) {
    final benefits = item['benefits'] as List<String>;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkBrown.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image or Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.peachBackground.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            child: item['image'] != null
                ? ClipOval(
                    child: Image.asset(
                      item['image'],
                      fit: BoxFit.cover,
                      width: 80,
                      height: 80,
                    ),
                  )
                : const Icon(
                    Icons.science,
                    size: 40,
                    color: AppTheme.darkBrown,
                  ),
          ),
          const SizedBox(height: 16),

          // Subtitle
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.brownAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              item['subtitle'],
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.brownAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Name
          Text(
            item['name'],
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.darkBrown,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            item['description'],
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.darkBrown.withOpacity(0.7),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),

          // Benefits Tags
          Wrap(
            spacing: 6,
            runSpacing: 6,
            alignment: WrapAlignment.center,
            children: benefits
                .map(
                  (benefit) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.peachBackground,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      benefit,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.darkBrown,
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
