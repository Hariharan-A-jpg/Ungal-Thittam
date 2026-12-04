import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../providers/profile_provider.dart';
import '../../providers/scheme_provider.dart';
import '../../models/scheme_model.dart';
import '../schemes/widgets/scheme_card.dart';
import '../schemes/all_schemes_screen.dart';
import '../../services/ai_engine.dart';
import '../../widgets/voice_assistant_modal.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isTamil = false;
  int _selectedIndex = 0;
  final TextEditingController _homeSearchController = TextEditingController();
  final AIEngine _aiEngine = AIEngine();
  String _homeSearchQuery = '';

  @override
  void dispose() {
    _homeSearchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadData());
  }

  void _loadData() {
    final profile = context.read<ProfileProvider>().profile;
    context.read<SchemeProvider>().loadSchemes(profile);
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final schemeProvider = context.watch<SchemeProvider>();
    final profile = profileProvider.profile;

    final recommendedList = schemeProvider.recommendedSchemes;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: _selectedIndex == 1
          ? const AllSchemesScreen(showBottomNav: false)
          : LayoutBuilder(
              builder: (context, constraints) {
                final isTablet = constraints.maxWidth >= 600;
                final contentPadding = isTablet ? 28.0 : 16.0;

          return CustomScrollView(
            slivers: [
              // ── 1. Gradient App Bar Header ────────────────────────────────
              SliverAppBar(
                expandedHeight: isTablet ? 210 : 180,
                pinned: true,
                backgroundColor: AppColors.primary,
                actions: [
                  // Language Toggle Button
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.4)),
                      ),
                      child: Text(
                        _isTamil ? 'EN' : 'த',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    onPressed: () => setState(() => _isTamil = !_isTamil),
                  ),
                  // Tamil Voice Assistant Mic Button
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.mic, color: Colors.white, size: 20),
                    ),
                    onPressed: () => VoiceAssistantModal.show(context),
                    tooltip: _t('Tamil Voice Search', 'தமிழ் குரல் தேடல்'),
                  ),
                  // Profile Icon Button
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person_outline,
                          color: Colors.white, size: 20),
                    ),
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.profile),
                  ),
                  const SizedBox(width: 8),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryGradient,
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                            contentPadding, 10, contentPadding, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.25),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                        color: Colors.white.withOpacity(0.3)),
                                  ),
                                  child: const Center(
                                    child: Text('🏛️',
                                        style: TextStyle(fontSize: 24)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _t('Ungal Thittam', 'உங்கள் திட்டம்'),
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: isTablet ? 22 : 20,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              _t(
                                'Hello, ${profile?.name.isNotEmpty == true ? profile!.name.split(' ').first : 'Welcome'} 👋',
                                'வணக்கம், ${profile?.name.isNotEmpty == true ? profile!.name.split(' ').first : 'வரவேற்கிறோம்'} 👋',
                              ),
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: isTablet ? 26 : 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              _t(
                                'Find schemes made for you',
                                'உங்களுக்கான திட்டங்களை கண்டறியுங்கள்',
                              ),
                              style: GoogleFonts.poppins(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // ── 1.5 Interactive Search & Eligibility Check Box ──────
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: contentPadding),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _homeSearchController,
                          onChanged: (val) {
                            setState(() {
                              _homeSearchQuery = val.trim();
                            });
                          },
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: AppColors.textPrimary),
                          decoration: InputDecoration(
                            hintText: _t(
                              'Search schemes or enter details to check eligibility...',
                              'திட்டம் அல்லது தகுதியை சரிபார்க்க தேடுக...',
                            ),
                            hintStyle: GoogleFonts.poppins(
                                color: AppColors.textHint, fontSize: 13),
                            prefixIcon: const Icon(Icons.search,
                                color: AppColors.primary, size: 22),
                            suffixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (_homeSearchQuery.isNotEmpty)
                                  IconButton(
                                    icon: const Icon(Icons.clear,
                                        color: Colors.grey, size: 20),
                                    onPressed: () {
                                      _homeSearchController.clear();
                                      setState(() {
                                        _homeSearchQuery = '';
                                      });
                                    },
                                  ),
                                IconButton(
                                  icon: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.12),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.mic,
                                        color: AppColors.primary, size: 20),
                                  ),
                                  onPressed: () =>
                                      VoiceAssistantModal.show(context),
                                  tooltip: _t(
                                      'Tamil Voice Search', 'தமிழ் குரல் தேடல்'),
                                ),
                              ],
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ── 1.8 FEATURE HERO: "Find Schemes For Me" AI Recommendation ──
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: contentPadding),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () =>
                              Navigator.pushNamed(context, AppRoutes.findSchemes),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF2563EB)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF1E3A8A).withOpacity(0.35),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                            color: Colors.white.withOpacity(0.3)),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.auto_awesome,
                                              color: Colors.amberAccent, size: 14),
                                          const SizedBox(width: 5),
                                          Text(
                                            _t('AI ELIGIBILITY ENGINE', 'AI தகுதி இயந்திரம்'),
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 0.8,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.15),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.arrow_forward,
                                          color: Colors.white, size: 18),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _t('Find Schemes For Me', 'எனக்கான திட்டங்களை கண்டறியுங்கள்'),
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _t(
                                    'Enter your profile details once and get personalized, verified Tamil Nadu & Central welfare recommendations.',
                                    'உங்கள் சுயவிவரத்தை ஒருமுறை வழங்கி உங்களுக்கான அரசு திட்டங்களை கண்டறியுங்கள்.',
                                  ),
                                  style: GoogleFonts.poppins(
                                    color: Colors.white.withOpacity(0.85),
                                    fontSize: 12,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        _t('Check My Eligibility 🚀', 'தகுதியை சரிபார்க்கவும் 🚀'),
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF1E3A8A),
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      _t('50+ Active Schemes', '50+ நேரலை திட்டங்கள்'),
                                      style: GoogleFonts.poppins(
                                        color: Colors.white70,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    if (_homeSearchQuery.isNotEmpty) ...[
                      _buildSearchResults(
                        context,
                        schemeProvider,
                        profileProvider,
                        contentPadding,
                      ),
                    ] else ...[
                      // ── 2. Responsive Quick Stats Row ───────────────────────
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: contentPadding),
                        child: Row(
                          children: [
                            _StatCard(
                              icon: '🏛️',
                              label: _t('Total\nSchemes', 'மொத்த\nதிட்டங்கள்'),
                              value: '50+',
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 10),
                            _StatCard(
                              icon: '📲',
                              label: _t('For\nYou', 'உங்களுக்கு\nகிடைக்கும்'),
                              value: recommendedList.length.toString(),
                              color: AppColors.secondary,
                            ),
                            const SizedBox(width: 10),
                            _StatCard(
                              icon: '🔖',
                              label: _t('Saved', 'சேமித்தது'),
                              value:
                                  (profile?.savedSchemes.length ?? 0).toString(),
                              color: AppColors.accent,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 26),

                      // ── 3. Recommended Schemes Header ───────────────────────
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: contentPadding),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _t('Recommended for You',
                                      'உங்களுக்கான பரிந்துரைகள்'),
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  _t(
                                    'Based on your profile',
                                    'உங்கள் சுயவிவரம் அடிப்படையில்',
                                  ),
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () =>
                                  setState(() => _selectedIndex = 1),
                              child: Text(
                                _t('View All', 'அனைத்தும்'),
                                style: GoogleFonts.poppins(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Horizontal Scrolling Recommended Scheme Cards
                      SizedBox(
                        height: 215,
                        child: recommendedList.isEmpty
                            ? _EmptyRecommended(isTamil: _isTamil)
                            : ListView.builder(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.symmetric(
                                    horizontal: contentPadding),
                                itemCount: recommendedList.length > 8
                                    ? 8
                                    : recommendedList.length,
                                itemBuilder: (ctx, i) {
                                  final scheme = recommendedList[i];
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 12),
                                    child: SchemeCard(
                                      scheme: scheme,
                                      isHorizontal: true,
                                      isTamil: _isTamil,
                                      onTap: () => Navigator.pushNamed(
                                        context,
                                        AppRoutes.schemeDetail,
                                        arguments: scheme,
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),

                      const SizedBox(height: 28),

                      // ── 4. Browse by Category Section ───────────────────────
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: contentPadding),
                        child: Text(
                          _t('Browse by Category', 'வகை மூலம் தேடுங்கள்'),
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Responsive Grid Layout (2-Column Mobile, 3-Column Tablet)
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: contentPadding),
                        child: isTablet
                            ? _buildTabletCategoryGrid(
                                context, schemeProvider, _isTamil)
                            : _buildMobileCategoryGrid(
                                context, schemeProvider, _isTamil),
                      ),

                      const SizedBox(height: 26),

                      // ── 5. AI Assistant Banner ─────────────────────────────
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: contentPadding),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () =>
                                Navigator.pushNamed(context, AppRoutes.aiChat),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF1A1A2E)
                                        .withOpacity(0.2),
                                    blurRadius: 14,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Center(
                                      child: Text('🤖',
                                          style: TextStyle(fontSize: 28)),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _t('AI Scheme Assistant',
                                              'AI திட்ட உதவியாளர்'),
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          _t(
                                            'Ask anything about schemes',
                                            'திட்டங்களைப் பற்றி கேளுங்கள்',
                                          ),
                                          style: GoogleFonts.poppins(
                                            color: Colors.white.withOpacity(0.7),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      _t('Chat', 'கேளு'),
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ── 6. All Schemes Banner ──────────────────────────────
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: contentPadding),
                        child: _AllSchemesBanner(
                          isTamil: _isTamil,
                          onTap: () =>
                              setState(() => _selectedIndex = 1),
                        ),
                      ),
                    ],

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          );
        },
      ),

      // ── Clean Navigation Bar ─────────────────────────────────────────────
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) {
          if (i == 2) {
            Navigator.pushNamed(context, AppRoutes.aiChat);
          } else if (i == 3) {
            Navigator.pushNamed(context, AppRoutes.profile);
          } else {
            setState(() => _selectedIndex = i);
          }
        },
        backgroundColor: Colors.white,
        elevation: 8,
        indicatorColor: AppColors.primary.withOpacity(0.15),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: AppColors.primary),
            label: _t('Home', 'முகப்பு'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.list_alt_outlined),
            selectedIcon:
                const Icon(Icons.list_alt, color: AppColors.primary),
            label: _t('Schemes', 'திட்டங்கள்'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.smart_toy_outlined),
            selectedIcon:
                const Icon(Icons.smart_toy, color: AppColors.primary),
            label: _t('AI Chat', 'AI'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon:
                const Icon(Icons.person, color: AppColors.primary),
            label: _t('Profile', 'சுயவிவரம்'),
          ),
        ],
      ),
    );
  }

  // 2-Column Grid for Mobile Phones
  Widget _buildMobileCategoryGrid(
      BuildContext context, SchemeProvider schemeProvider, bool isTamil) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.education,
                count: schemeProvider.getCountByCategory(SchemeCategory.education),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.education,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.farmer,
                count: schemeProvider.getCountByCategory(SchemeCategory.farmer),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.farmer,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.women,
                count: schemeProvider.getCountByCategory(SchemeCategory.women),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.women,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.scholarship,
                count: schemeProvider.getCountByCategory(SchemeCategory.scholarship),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.scholarship,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.health,
                count: schemeProvider.getCountByCategory(SchemeCategory.health),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.health,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.employment,
                count: schemeProvider.getCountByCategory(SchemeCategory.employment),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.employment,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 3-Column Grid for Tablet Screens
  Widget _buildTabletCategoryGrid(
      BuildContext context, SchemeProvider schemeProvider, bool isTamil) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.education,
                count: schemeProvider.getCountByCategory(SchemeCategory.education),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.education,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.farmer,
                count: schemeProvider.getCountByCategory(SchemeCategory.farmer),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.farmer,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.women,
                count: schemeProvider.getCountByCategory(SchemeCategory.women),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.women,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.scholarship,
                count: schemeProvider.getCountByCategory(SchemeCategory.scholarship),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.scholarship,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.health,
                count: schemeProvider.getCountByCategory(SchemeCategory.health),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.health,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CategoryCard(
                category: SchemeCategory.employment,
                count: schemeProvider.getCountByCategory(SchemeCategory.employment),
                isTamil: isTamil,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categorySchemes,
                  arguments: SchemeCategory.employment,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Real-time Home Search & Eligibility Results View
  Widget _buildSearchResults(
    BuildContext context,
    SchemeProvider schemeProvider,
    ProfileProvider profileProvider,
    double contentPadding,
  ) {
    final searchResults = _aiEngine.querySchemes(
      _homeSearchQuery,
      profileProvider.profile,
      availableSchemes: schemeProvider.allSchemes,
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: contentPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _t('Matching Schemes (${searchResults.length})',
                    'பொருத்தமான திட்டங்கள் (${searchResults.length})'),
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () {
                  _homeSearchController.clear();
                  setState(() => _homeSearchQuery = '');
                },
                child: Text(
                  _t('Clear Search', 'தேடலை நீக்கு'),
                  style: GoogleFonts.poppins(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (searchResults.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  _t('No matching schemes found for "$_homeSearchQuery"',
                      '"$_homeSearchQuery" க்கு எந்த திட்டமும் கிடைக்கவில்லை'),
                  style: GoogleFonts.poppins(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                final aiResult = searchResults[index];
                final scheme = aiResult.scheme;
                final isSaved = profileProvider.isSchemeSelected(scheme.id);

                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.12),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle,
                              color: AppColors.success, size: 16),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              _isTamil
                                  ? 'தகுதி: ${aiResult.matchReasonsTamil.join(" • ")}'
                                  : 'Eligible: ${aiResult.matchReasons.join(" • ")}',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.success,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${aiResult.confidence}% Match',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SchemeCard(
                      scheme: scheme,
                      isTamil: _isTamil,
                      isSaved: isSaved,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.schemeDetail,
                        arguments: scheme,
                      ),
                      onSave: () =>
                          profileProvider.toggleSaveScheme(scheme.id),
                    ),
                    const SizedBox(height: 12),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}

// ── Premium Category Card Component ───────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  final SchemeCategory category;
  final int count;
  final bool isTamil;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.count,
    required this.isTamil,
    required this.onTap,
  });

  Color get _color {
    switch (category) {
      case SchemeCategory.education:
        return AppColors.educationColor;
      case SchemeCategory.farmer:
        return AppColors.farmerColor;
      case SchemeCategory.women:
        return AppColors.womenColor;
      case SchemeCategory.scholarship:
        return AppColors.scholarshipColor;
      case SchemeCategory.health:
        return AppColors.healthColor;
      case SchemeCategory.employment:
        return AppColors.employmentColor;
      case SchemeCategory.housing:
        return Colors.brown;
      case SchemeCategory.socialSecurity:
        return Colors.deepOrange;
      case SchemeCategory.differentlyAbled:
        return Colors.purple;
      case SchemeCategory.entrepreneurship:
        return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _color.withOpacity(0.2)),
            boxShadow: [
              BoxShadow(
                color: _color.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      category.emoji,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$count',
                      style: TextStyle(
                        color: _color,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                isTamil ? category.displayNameTamil : category.displayName,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Stat Card Component ───────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: AppColors.textSecondary,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── All Schemes Banner Component ──────────────────────────────────────────────

class _AllSchemesBanner extends StatelessWidget {
  final bool isTamil;
  final VoidCallback onTap;
  const _AllSchemesBanner({required this.isTamil, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.secondaryGradient,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary.withOpacity(0.2),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              const Text('📋', style: TextStyle(fontSize: 36)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isTamil ? 'அனைத்து திட்டங்களும்' : 'All Schemes',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      isTamil
                          ? '50+ திட்டங்கள் தேடுங்கள்'
                          : 'Browse all 50+ schemes',
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Empty Recommended State Component ────────────────────────────────────────

class _EmptyRecommended extends StatelessWidget {
  final bool isTamil;
  const _EmptyRecommended({required this.isTamil});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        isTamil
            ? 'சுயவிவரம் பூர்த்தி செய்யுங்கள்'
            : 'Complete profile for recommendations',
        style: GoogleFonts.poppins(color: AppColors.textSecondary),
      ),
    );
  }
}