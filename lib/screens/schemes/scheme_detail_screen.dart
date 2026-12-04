import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/scheme_model.dart';
import '../../providers/profile_provider.dart';
import '../../services/url_launcher_helper.dart';

class SchemeDetailScreen extends StatefulWidget {
  final SchemeModel scheme;
  const SchemeDetailScreen({super.key, required this.scheme});

  @override
  State<SchemeDetailScreen> createState() => _SchemeDetailScreenState();
}

class _SchemeDetailScreenState extends State<SchemeDetailScreen> {
  bool _isTamil = false;

  String _t(String en, String ta) => _isTamil ? ta : en;

  Color get _categoryColor {
    switch (widget.scheme.category) {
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

  Future<void> _launchUrl() async {
    await openOfficialPortal(
      context,
      widget.scheme.applyUrl,
      isTamil: _isTamil,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final scheme = widget.scheme;
    final isSaved = profileProvider.isSchemeSelected(scheme.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Colored app bar
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: _categoryColor,
            actions: [
              // Language toggle
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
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
              // Save button
              IconButton(
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_outline,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () =>
                    profileProvider.toggleSaveScheme(scheme.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: _categoryColor,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Category + Govt badge
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${scheme.category.emoji} ${_t(scheme.category.displayName, scheme.category.displayNameTamil)}',
                                style: GoogleFonts.notoSans(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                scheme.isCentral
                                    ? '🇮🇳 Central Govt'
                                    : '🟠 TN Govt',
                                style: GoogleFonts.notoSans(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _t(scheme.name, scheme.nameTamil),
                          style: GoogleFonts.notoSans(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Save status banner
                  if (isSaved)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: AppColors.success.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.bookmark,
                              color: AppColors.success, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            _t(
                              'Saved to your profile',
                              'உங்கள் சுயவிவரத்தில் சேமிக்கப்பட்டது',
                            ),
                            style: GoogleFonts.notoSans(
                              color: AppColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Data Freshness & Verification Status Badge
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.verified, color: Colors.blue, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              '${_t("Verification Status", "சரிபார்ப்பு நிலை")}: ${scheme.verificationStatus.toUpperCase()}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_t("Last Updated", "கடைசியாக புதுப்பிக்கப்பட்டது")}: ${scheme.lastUpdated != null ? scheme.lastUpdated.toString().split(" ").first : "Recently Verified"} (${scheme.dataOrigin})',
                          style: const TextStyle(fontSize: 12, color: Colors.black87),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_t("Official Source", "அதிகாரப்பூர்வ தளம்")}: ${scheme.sourceUrl}',
                          style: const TextStyle(fontSize: 11, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  // Fallback Disclaimer Box
                  // Government Department & Level Badges
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _categoryColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: _categoryColor.withOpacity(0.3)),
                        ),
                        child: Text(
                          scheme.governmentLevel,
                          style: TextStyle(
                            color: _categoryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          scheme.department,
                          style: GoogleFonts.notoSans(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.all(14),
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.shade700, width: 1),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.warning_amber_rounded, color: Colors.amber.shade900, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _t(
                              '⚠️ Disclaimer: Government scheme rules, benefits, and deadlines change frequently. Please verify details on the official website before applying.',
                              '⚠️ அறிவிப்பு: அரசு திட்டங்களின் விதிகள் மற்றும் காலக்கெடு அடிக்கடி மாறக்கூடும். விண்ணப்பிக்கும் முன் அதிகாரப்பூர்வ அரசு இணையதளத்தில் சரிபார்க்கவும்.',
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.amber.shade900,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Description
                  _buildSection(
                    icon: '📋',
                    title: _t('About this Scheme', 'இந்த திட்டம் பற்றி'),
                    content: _t(
                        scheme.description, scheme.descriptionTamil),
                    color: _categoryColor,
                  ),

                  const SizedBox(height: 16),

                  // Eligibility
                  _buildSection(
                    icon: '✅',
                    title: _t('Eligibility Criteria', 'தகுதி நிபந்தனைகள்'),
                    content: _t(
                        scheme.eligibility, scheme.eligibilityTamil),
                    color: AppColors.success,
                  ),

                  const SizedBox(height: 16),

                  // Benefits
                  _buildSection(
                    icon: '🎁',
                    title: _t('Benefits / Entitlements', 'சலுகைகள் மற்றும் பயன்கள்'),
                    content:
                        _t(scheme.benefits, scheme.benefitsTamil),
                    color: AppColors.accent,
                  ),

                  const SizedBox(height: 16),

                  // Required Documents Section
                  if (scheme.requiredDocuments.isNotEmpty) ...[
                    _buildSection(
                      icon: '📄',
                      title: _t('Required Documents', 'தேவையான ஆவணங்கள்'),
                      content: scheme.requiredDocuments.map((d) => '• $d').join('\n'),
                      color: Colors.indigo,
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Application Procedure Section
                  if (scheme.applicationProcess.isNotEmpty) ...[
                    _buildSection(
                      icon: '📝',
                      title: _t('How to Apply', 'விண்ணப்பிக்கும் முறை'),
                      content: scheme.applicationProcess,
                      color: Colors.teal,
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Source Transparency & Verification Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.verified_outlined, color: AppColors.primary, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              _t('Source & Verification Transparency', 'தகவல் மூலம் & சரிபார்ப்பு'),
                              style: GoogleFonts.notoSans(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${_t("Department", "துறை")}: ${scheme.department}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_t("Status", "நிலை")}: Active (நேரலை) • ${_t("Last Verified", "கடைசியாக சரிபார்க்கப்பட்டது")}: ${scheme.lastUpdated != null ? "${scheme.lastUpdated!.day}/${scheme.lastUpdated!.month}/${scheme.lastUpdated!.year}" : "Recently Verified"}',
                          style: TextStyle(fontSize: 11.5, color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: scheme.tags
                        .map((tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: _categoryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color:
                                        _categoryColor.withOpacity(0.3)),
                              ),
                              child: Text(
                                '#$tag',
                                style: TextStyle(
                                  color: _categoryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ))
                        .toList(),
                  ),

                  const SizedBox(height: 24),

                  // Verify on Official Website Button
                  OutlinedButton.icon(
                    onPressed: () => openOfficialPortal(
                      context,
                      scheme.officialUrl,
                      isTamil: _isTamil,
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: _categoryColor, width: 1.5),
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    icon: Icon(Icons.verified, color: _categoryColor, size: 18),
                    label: Text(
                      _t('Verify on Official Website ↗', 'அதிகாரப்பூர்வ இணையதளத்தில் சரிபார்க்க ↗'),
                      style: GoogleFonts.notoSans(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: _categoryColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Apply Button
                  ElevatedButton(
                    onPressed: _launchUrl,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _categoryColor,
                      minimumSize: const Size(double.infinity, 58),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.open_in_new,
                            color: Colors.white, size: 22),
                        const SizedBox(width: 10),
                        Text(
                          _t(
                            'Apply Online / விண்ணப்பிக்கவும்',
                            'இப்போது விண்ணப்பிக்கவும்',
                          ),
                          style: GoogleFonts.notoSans(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Save button
                  OutlinedButton(
                    onPressed: () =>
                        profileProvider.toggleSaveScheme(scheme.id),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: _categoryColor, width: 1.5),
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isSaved
                              ? Icons.bookmark
                              : Icons.bookmark_outline,
                          color: _categoryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isSaved
                              ? _t('Saved', 'சேமிக்கப்பட்டது')
                              : _t('Save Scheme', 'திட்டம் சேமி'),
                          style: TextStyle(
                            color: _categoryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String icon,
    required String title,
    required String content,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.notoSans(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),
          Text(
            content,
            style: GoogleFonts.notoSans(
              fontSize: 15,
              color: AppColors.textPrimary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
