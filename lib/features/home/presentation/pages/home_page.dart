import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/app_theme.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/ingredients_section.dart';
import '../widgets/benefits_section.dart';
import '../widgets/commitment_section.dart';
import '../widgets/footer_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Keys to locate sections
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _ingredientsKey = GlobalKey();
  final GlobalKey _benefitsKey = GlobalKey();

  // Scroll Controller
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Function to handle scrolling
  void _scrollToSection(GlobalKey key) {
    print("Scrolling to section...");
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    } else {
      print("Context is null for key: $key");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar:
          true, // Allow content to go behind transparent navbar if needed
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', height: 40),
            const SizedBox(width: 8),
            Text(
              'Soybloom',
              style: GoogleFonts.leckerliOne(
                color: AppTheme.darkBrown,
                fontSize: 28,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white.withOpacity(0.9),
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        actions: [
          // Desktop Menu (Hidden on mobile usually, but for web we show it)
          // We can use a LayoutBuilder here or just show proper icons
          _buildNavButton('Beranda', _homeKey),
          _buildNavButton('Tentang', _aboutKey),
          _buildNavButton('Bahan', _ingredientsKey),
          _buildNavButton('Manfaat', _benefitsKey),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        // controller: _scrollController, // Note: ensureVisible works better without assigning controller sometimes if we want default behavior, but explicit is good.
        // Actually for ensureVisible to work with SingleChildScrollView, easier to not fight the controller if we don't strictly need to track offset.
        // We will stick to implicit Scrollable lookup.
        child: Column(
          children: [
            // Add extra top padding so content isn't hidden behind AppBar
            SizedBox(
              height: kToolbarHeight + MediaQuery.of(context).padding.top,
            ),

            Container(key: _homeKey, child: const HeroSection()),
            Container(key: _aboutKey, child: const AboutSection()),
            Container(key: _ingredientsKey, child: const IngredientsSection()),
            Container(key: _benefitsKey, child: const BenefitsSection()),
            const CommitmentSection(),
            const FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(String title, GlobalKey key) {
    // Hide on very small screens? usually Flutter Web handles this or we use responsive wrapper.
    // For simplicity, we just show text buttons.
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: TextButton(
        onPressed: () => _scrollToSection(key),
        child: Text(
          title,
          style: const TextStyle(
            color: AppTheme.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
