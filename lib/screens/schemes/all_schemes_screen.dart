import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../models/scheme_model.dart';
import '../../providers/scheme_provider.dart';
import '../../providers/profile_provider.dart';
import 'widgets/scheme_card.dart';

/// All Schemes Screen - Displays all present schemes with search, category filters,
/// bookmark management, and multi-language support.
class AllSchemesScreen extends StatefulWidget {
  final bool showBottomNav;
  const AllSchemesScreen({super.key, this.showBottomNav = true});

  @override
  State<AllSchemesScreen> createState() => _AllSchemesScreenState();
}

class _AllSchemesScreenState extends State<AllSchemesScreen> {
  bool _isTamil = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final schemeProvider = context.read<SchemeProvider>();
    _searchController.text = schemeProvider.searchQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  @override
  Widget build(BuildContext context) {
    final schemeProvider = context.watch<SchemeProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final schemes = schemeProvider.filteredSchemes;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        title: Text(
          _t('All Government Schemes', 'அனைத்து அரசு திட்டங்கள்'),
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          // Live Refresh Sync Button
          IconButton(
            icon: schemeProvider.isSyncing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2),
                  )
                : const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => schemeProvider.triggerLiveSync(forceScrape: true),
            tooltip: _t('Sync Schemes', 'திட்டங்கள் புதுப்பி'),
          ),
          // Language Toggle Button
          IconButton(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.4)),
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
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // ── Search & Filter Header ──────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                // Search Input Field
                TextField(
                  controller: _searchController,
                  onChanged: (val) => schemeProvider.search(val),
                  style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: _t('Search schemes by name or keyword...',
                        'திட்டம் அல்லது விசைச்சொல் தேடுக...'),
                    hintStyle: GoogleFonts.poppins(
                        color: AppColors.textHint, fontSize: 13),
                    prefixIcon:
                        const Icon(Icons.search, color: AppColors.primary),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: Colors.grey),
                            onPressed: () {
                              _searchController.clear();
                              schemeProvider.search('');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Category Chips Selector
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _CategoryFilterChip(
                        label: _t('All (${schemeProvider.allSchemes.length})',
                            'அனைத்தும் (${schemeProvider.allSchemes.length})'),
                        isSelected: schemeProvider.selectedCategory == null,
                        onTap: () => schemeProvider.setCategory(null),
                      ),
                      ...SchemeCategory.values.map((cat) {
                        final count = schemeProvider.getCountByCategory(cat);
                        final label =
                            '${cat.emoji} ${_t(cat.displayName, cat.displayNameTamil)} ($count)';
                        return _CategoryFilterChip(
                          label: label,
                          isSelected: schemeProvider.selectedCategory == cat,
                          onTap: () => schemeProvider.setCategory(cat),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Scheme Count & Active Filter Indicator ──────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _t('Showing ${schemes.length} Schemes',
                      '${schemes.length} திட்டங்கள் காண்பிக்கப்படுகின்றன'),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (schemeProvider.selectedCategory != null ||
                    schemeProvider.searchQuery.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      _searchController.clear();
                      schemeProvider.clearFilters();
                    },
                    icon: const Icon(Icons.close, size: 14, color: AppColors.error),
                    label: Text(
                      _t('Clear Filters', 'வடிகட்டிகளை நீக்கு'),
                      style: GoogleFonts.poppins(
                          color: AppColors.error,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),

          // ── Scheme List View ───────────────────────────────────────────
          Expanded(
            child: schemes.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🔍', style: TextStyle(fontSize: 52)),
                          const SizedBox(height: 14),
                          Text(
                            _t('No schemes match your criteria',
                                'உங்கள் தேடலுக்கு ஏற்ற திட்டங்கள் இல்லை'),
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _t('Try clearing filters or searching with different keywords.',
                                'வடிகட்டிகளை மாற்றி அல்லது வேறு சொற்களைப் பயன்படுத்தி தேடுங்கள்.'),
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 18),
                          ElevatedButton(
                            onPressed: () {
                              _searchController.clear();
                              schemeProvider.clearFilters();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text(
                              _t('View All Schemes', 'எல்லா திட்டங்களையும் பார்'),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: schemes.length,
                    itemBuilder: (context, index) {
                      final scheme = schemes[index];
                      final isSaved =
                          profileProvider.isSchemeSelected(scheme.id);
                      return SchemeCard(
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
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: widget.showBottomNav
          ? NavigationBar(
              selectedIndex: 1,
              onDestinationSelected: (i) {
                if (i == 0) {
                  Navigator.pushReplacementNamed(context, AppRoutes.home);
                } else if (i == 1) {
                  // Already on Schemes tab
                } else if (i == 2) {
                  Navigator.pushNamed(context, AppRoutes.aiChat);
                } else if (i == 3) {
                  Navigator.pushNamed(context, AppRoutes.profile);
                }
              },
              backgroundColor: Colors.white,
              elevation: 8,
              indicatorColor: AppColors.primary.withOpacity(0.15),
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon:
                      const Icon(Icons.home, color: AppColors.primary),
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
            )
          : null,
    );
  }
}

class _CategoryFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: Colors.white,
        backgroundColor: Colors.white.withOpacity(0.2),
        labelStyle: TextStyle(
          color: isSelected ? AppColors.primary : Colors.white,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
          ),
        ),
        showCheckmark: false,
      ),
    );
  }
}