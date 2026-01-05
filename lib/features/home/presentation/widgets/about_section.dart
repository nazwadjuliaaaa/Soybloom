import 'package:flutter/material.dart';
import '../../../../core/app_theme.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      color: Colors.white,
      child: Column(
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.peachBackground.withOpacity(0.5),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              'ℹ️ Tentang Kami',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.darkBrown,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Lahir dari Kebutuhan Sehat',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppTheme.darkBrown,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),

          // Main Content
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: [
                // Story Card
                _buildContentCard(
                  context,
                  icon: Icons.lightbulb_outline,
                  title: 'Ide & Latar Belakang',
                  content:
                      'Soybloom ChiaRaisin Yogurt lahir dari kebutuhan akan produk yogurt yang lebih ramah bagi tubuh dan lingkungan. Berangkat dari meningkatnya kesadaran masyarakat terhadap pola makan sehat dan plant-based, Soybloom dikembangkan menggunakan susu kedelai sebagai alternatif susu hewani, tanpa mengurangi nilai gizi dan cita rasa.',
                ),
                const SizedBox(height: 20),

                // Process Card
                _buildContentCard(
                  context,
                  icon: Icons.science_outlined,
                  title: 'Proses Pembuatan',
                  content:
                      'Proses pembuatan Soybloom dilakukan melalui fermentasi terkontrol menggunakan kultur yogurt aktif, sehingga menghasilkan yogurt nabati dengan tekstur lembut dan rasa asam yang ringan. Penambahan chia seed dan kismis bukan hanya untuk cita rasa, tetapi juga untuk meningkatkan kandungan serat, energi alami, dan manfaat kesehatan secara keseluruhan.',
                ),
                const SizedBox(height: 20),

                // Values Card
                _buildContentCard(
                  context,
                  icon: Icons.verified_user_outlined,
                  title: 'Komitmen Transparansi',
                  content:
                      'Soybloom mengusung prinsip clean label dan transparansi, di mana konsumen dapat mengetahui secara jelas apa saja yang terkandung dalam produk. Website ini merupakan bagian dari komitmen tersebut, agar setiap konsumen merasa aman dan yakin dalam mengonsumsi Soybloom ChiaRaisin Yogurt.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // Values Icons Row
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildValueIcon(context, Icons.spa, 'Natural'),
                _buildValueIcon(context, Icons.visibility, 'Transparan'),
                _buildValueIcon(context, Icons.eco, 'Berkelanjutan'),
                _buildValueIcon(context, Icons.favorite, 'Sehat'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.peachBackground.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.brownAccent.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.darkBrown.withOpacity(0.1),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Icon(icon, color: AppTheme.brownAccent, size: 28),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.darkBrown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.darkBrown.withOpacity(0.8),
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildValueIcon(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.peachBackground,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.brownAccent.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(icon, color: AppTheme.darkBrown, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.darkBrown,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
