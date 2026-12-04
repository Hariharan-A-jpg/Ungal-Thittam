import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../models/scheme_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../providers/scheme_provider.dart';
import '../../data/schemes_data.dart';
import '../schemes/widgets/scheme_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  bool _isTamil = false;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance
        .addPostFrameCallback((_) => context.read<ProfileProvider>().loadProfile());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          _t('Logout', 'வெளியேறு'),
          style: GoogleFonts.notoSans(fontWeight: FontWeight.bold),
        ),
        content: Text(
          _t('Are you sure you want to logout?',
              'வெளியேற விரும்புகிறீர்களா?'),
          style: GoogleFonts.notoSans(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_t('Cancel', 'ரத்து செய்'),
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
            child: Text(_t('Logout', 'வெளியேறு')),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<ProfileProvider>().clearProfile();
      context.read<SchemeProvider>().clearFilters();
      await context.read<AuthProvider>().signOut();
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
            context, AppRoutes.login, (route) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final profile = profileProvider.profile;

    final savedSchemes = profile == null
        ? <SchemeModel>[]
        : SchemesData.allSchemes
            .where((s) => profile.savedSchemes.contains(s.id))
            .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 290,
            pinned: true,
            backgroundColor: AppColors.secondary,
            actions: [
              IconButton(
                icon: const Icon(Icons.admin_panel_settings, color: Colors.white),
                tooltip: 'Admin Scheme Portal',
                onPressed: () => Navigator.pushNamed(context, AppRoutes.adminSchemes),
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _isTamil ? 'EN' : 'தமிழ்',
                    style: GoogleFonts.notoSans(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                  ),
                ),
                onPressed: () =>
                    setState(() => _isTamil = !_isTamil),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.secondaryGradient,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 16),
                        // Avatar
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.white, width: 3),
                          ),
                          child: Center(
                            child: Text(
                              profile?.name.isNotEmpty == true
                                  ? profile!.name[0].toUpperCase()
                                  : '👤',
                              style: GoogleFonts.notoSans(
                                fontSize: 40,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          profile?.name.isNotEmpty == true
                              ? profile!.name
                              : _t('User', 'பயனர்'),
                          style: GoogleFonts.notoSans(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        if (profile?.district.isNotEmpty == true)
                          Text(
                            '📍 ${profile!.district}',
                            style: GoogleFonts.notoSans(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 14),
                          ),
                        const SizedBox(height: 10),
                        // Profile stats row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _ProfileStat(
                              label: _t('Saved', 'சேமித்தவை'),
                              value: savedSchemes.length.toString(),
                            ),
                            _VerticalDivider(),
                            _ProfileStat(
                              label: _t('Age', 'வயது'),
                              value: profile?.age.toString() ?? '-',
                            ),
                            _VerticalDivider(),
                            _ProfileStat(
                              label: _t('Income', 'வருமானம்'),
                              value: profile?.annualIncome != null
                                  ? '₹${(profile!.annualIncome / 1000).toStringAsFixed(0)}K'
                                  : '-',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            bottom: TabBar(
              controller: _tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.6),
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              tabs: [
                Tab(text: _t('My Profile', 'என் சுயவிவரம்')),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_t('Saved', 'சேமித்தவை')),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          savedSchemes.length.toString(),
                          style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            // ── Profile Tab ────────────────────────────────────────────────
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Profile info card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.secondary.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _InfoRow(
                          icon: Icons.person_outline,
                          label: _t('Name', 'பெயர்'),
                          value: profile?.name.isNotEmpty == true
                              ? profile!.name
                              : _t('Not set', 'அமைக்கப்படவில்லை'),
                        ),
                        _InfoRow(
                          icon: Icons.email_outlined,
                          label: _t('Email', 'மின்னஞ்சல்'),
                          value: profile?.email.isNotEmpty == true
                              ? profile!.email
                              : _t('Not set', 'அமைக்கப்படவில்லை'),
                        ),
                        _InfoRow(
                          icon: Icons.cake_outlined,
                          label: _t('Age', 'வயது'),
                          value: profile?.age != null && profile!.age > 0
                              ? '${profile.age} ${_t('years', 'ஆண்டுகள்')}'
                              : _t('Not set', '-'),
                        ),
                        _InfoRow(
                          icon: Icons.people_outline,
                          label: _t('Gender', 'பாலினம்'),
                          value: profile?.gender.isNotEmpty == true
                              ? profile!.gender
                              : _t('Not set', '-'),
                        ),
                        _InfoRow(
                          icon: Icons.location_on_outlined,
                          label: _t('District', 'மாவட்டம்'),
                          value: profile?.district.isNotEmpty == true
                              ? profile!.district
                              : _t('Not set', '-'),
                        ),
                        _InfoRow(
                          icon: Icons.work_outline,
                          label: _t('Occupation', 'தொழில்'),
                          value: profile?.occupation.isNotEmpty == true
                              ? profile!.occupation
                              : _t('Not set', '-'),
                        ),
                        _InfoRow(
                          icon: Icons.currency_rupee,
                          label: _t('Annual Income', 'ஆண்டு வருமானம்'),
                          value:
                              profile?.annualIncome != null &&
                                      profile!.annualIncome > 0
                                  ? '₹${profile.annualIncome.toStringAsFixed(0)}'
                                  : _t('Not set', '-'),
                        ),
                        _InfoRow(
                          icon: Icons.group_outlined,
                          label: _t('Category', 'வகை'),
                          value: profile?.casteCategory.isNotEmpty == true
                              ? profile!.casteCategory
                              : _t('Not set', '-'),
                          isLast: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Edit Profile Button
                  OutlinedButton(
                    onPressed: () => Navigator.pushNamed(
                        context, AppRoutes.profileSetup),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                          color: AppColors.secondary, width: 1.5),
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.edit_outlined,
                            color: AppColors.secondary),
                        const SizedBox(width: 8),
                        Text(
                          _t('Edit Profile', 'சுயவிவரம் திருத்து'),
                          style: GoogleFonts.notoSans(
                            color: AppColors.secondary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Logout
                  ElevatedButton(
                    onPressed: _logout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error.withOpacity(0.1),
                      foregroundColor: AppColors.error,
                      minimumSize: const Size(double.infinity, 52),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.logout, color: AppColors.error),
                        const SizedBox(width: 8),
                        Text(
                          _t('Logout', 'வெளியேறு'),
                          style: GoogleFonts.notoSans(
                            color: AppColors.error,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            // ── Saved Schemes Tab ──────────────────────────────────────────
            savedSchemes.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('🔖', style: TextStyle(fontSize: 48)),
                        const SizedBox(height: 12),
                        Text(
                          _t(
                            'No saved schemes yet',
                            'சேமித்த திட்டங்கள் இல்லை',
                          ),
                          style: GoogleFonts.notoSans(
                            color: AppColors.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _t(
                            'Tap the bookmark icon to save schemes',
                            'திட்டங்களை சேமிக்க புக்மார்க் ஐகானை தட்டவும்',
                          ),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.notoSans(
                            color: AppColors.textHint,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: savedSchemes.length,
                    itemBuilder: (ctx, i) {
                      final scheme = savedSchemes[i];
                      return SchemeCard(
                        scheme: scheme,
                        isTamil: _isTamil,
                        isSaved: true,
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
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String label;
  final String value;
  const _ProfileStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.notoSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.notoSans(
                color: Colors.white.withOpacity(0.8), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 1,
      color: Colors.white.withOpacity(0.3),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: AppColors.secondary, size: 22),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.notoSans(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    value,
                    style: GoogleFonts.notoSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(height: 1, color: AppColors.divider),
      ],
    );
  }
}