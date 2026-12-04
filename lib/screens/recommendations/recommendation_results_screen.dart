import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../models/citizen_profile_model.dart';
import '../../models/scheme_model.dart';
import '../../services/eligibility_engine.dart';
import '../../services/ai_recommendation_service.dart';
import '../../services/url_launcher_helper.dart';

class RecommendationResultsScreen extends StatefulWidget {
  final CitizenProfileModel citizenProfile;
  final EligibilityEngineResult eligibilityResult;
  final List<AIRecommendedScheme> aiRecommendations;

  const RecommendationResultsScreen({
    super.key,
    required this.citizenProfile,
    required this.eligibilityResult,
    required this.aiRecommendations,
  });

  @override
  State<RecommendationResultsScreen> createState() => _RecommendationResultsScreenState();
}

class _RecommendationResultsScreenState extends State<RecommendationResultsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isTamil = false;

  String _t(String en, String ta) => _isTamil ? ta : en;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    await openOfficialPortal(context, url, isTamil: _isTamil);
  }

  @override
  Widget build(BuildContext context) {
    final eligibleList = widget.aiRecommendations
        .where((r) => r.status == EligibilityStatus.eligible)
        .toList();

    final potentiallyEligibleList = widget.aiRecommendations
        .where((r) => r.status == EligibilityStatus.potentiallyEligible)
        .toList();

    final otherSchemes = widget.eligibilityResult.otherSchemes;

    final totalMatched = eligibleList.length + potentiallyEligibleList.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          _t('Schemes You May Be Eligible For', 'நீங்கள் தகுதிபெறக்கூடிய திட்டங்கள்'),
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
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
                style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
            onPressed: () => setState(() => _isTamil = !_isTamil),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.secondary,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13),
          tabs: [
            Tab(text: '${_t("Highly Relevant", "முக்கிய தகுதி")} (${eligibleList.length})'),
            Tab(text: '${_t("Potentially Eligible", "வாய்ப்புள்ளவை")} (${potentiallyEligibleList.length})'),
            Tab(text: '${_t("Explore More", "மேலும் காண்க")} (${otherSchemes.length})'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Match Summary Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.06),
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: totalMatched > 0 ? Colors.green.shade50 : Colors.orange.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    totalMatched > 0 ? Icons.check_circle : Icons.info_outline,
                    color: totalMatched > 0 ? Colors.green : Colors.orange,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t(
                          '$totalMatched schemes matched your profile',
                          '$totalMatched திட்டங்கள் உங்கள் விவரத்திற்கு பொருந்துகின்றன',
                        ),
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        _isTamil
                            ? widget.eligibilityResult.disclaimerTamil
                            : widget.eligibilityResult.disclaimer,
                        style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab 1: Highly Relevant
                _buildSchemeList(
                  items: eligibleList,
                  emptyMessageEn:
                      'No schemes strictly match 100% of the criteria yet. Check "Potentially Eligible" for schemes requiring document verification.',
                  emptyMessageTa:
                      '100% முழு தகுதி திட்டங்கள் கிடைக்கவில்லை. ஆவண சரிபார்ப்பு தேவைப்படும் திட்டங்களுக்கு "வாய்ப்புள்ளவை" பகுதியை பார்க்கவும்.',
                ),

                // Tab 2: Potentially Eligible
                _buildSchemeList(
                  items: potentiallyEligibleList,
                  emptyMessageEn: 'No additional potentially eligible schemes identified.',
                  emptyMessageTa: 'கூடுதல் வாய்ப்புள்ள திட்டங்கள் எதுவும் இல்லை.',
                ),

                // Tab 3: Explore More
                _buildOtherSchemesList(otherSchemes),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSchemeList({
    required List<AIRecommendedScheme> items,
    required String emptyMessageEn,
    required String emptyMessageTa,
  }) {
    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🔍', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 16),
              Text(
                _t(emptyMessageEn, emptyMessageTa),
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.edit, size: 18),
                label: Text(_t('Update Profile', 'சுயவிவரம் திருத்து')),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final rec = items[index];
        return _buildRecommendationCard(rec);
      },
    );
  }

  Widget _buildRecommendationCard(AIRecommendedScheme rec) {
    final scheme = rec.scheme;
    final isEligible = rec.status == EligibilityStatus.eligible;

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isEligible ? Colors.green.shade200 : Colors.amber.shade200,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Header with Status Badge
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            decoration: BoxDecoration(
              color: isEligible ? Colors.green.shade50 : Colors.amber.shade50,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Category Chip
                Row(
                  children: [
                    Text(scheme.category.emoji, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 6),
                    Text(
                      _isTamil ? scheme.category.displayNameTamil : scheme.category.displayName,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        scheme.governmentLevel,
                        style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                // Eligibility Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isEligible ? Colors.green : Colors.amber.shade800,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isEligible ? Icons.verified : Icons.hourglass_top,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _isTamil ? rec.status.labelTamil : rec.status.label,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Scheme Title
                Text(
                  _t(scheme.name, scheme.nameTamil),
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  scheme.department,
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                ),

                const SizedBox(height: 14),

                // "Why this is recommended" AI Box
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blueGrey.shade100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.auto_awesome, color: Color(0xFF2563EB), size: 16),
                          const SizedBox(width: 6),
                          Text(
                            _t('Why this is recommended:', 'ஏன் இது பரிந்துரைக்கப்படுகிறது:'),
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: const Color(0xFF1E3A8A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _isTamil ? rec.personalizedReasonTa : rec.personalizedReasonEn,
                        style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textPrimary, height: 1.4),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Benefits Highlight
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('🎁', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _t('Benefits / Financial Grant:', 'சலுகைகள் / நிதியுதவி:'),
                            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            _t(scheme.benefits, scheme.benefitsTamil).split('\n').first,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.green.shade800,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Required Documents Chips
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('📄', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _t('Key Required Documents:', 'முக்கிய ஆவணங்கள்:'),
                            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: scheme.requiredDocuments.take(3).map((doc) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(doc, style: GoogleFonts.poppins(fontSize: 11)),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Source Transparency Row
                Row(
                  children: [
                    const Icon(Icons.verified_user_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        _t(
                          'Source: ${scheme.department} • Active',
                          'மூலம்: ${scheme.department} • நேரலை',
                        ),
                        style: GoogleFonts.poppins(fontSize: 10.5, color: Colors.grey.shade600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.schemeDetail,
                            arguments: scheme,
                          );
                        },
                        icon: const Icon(Icons.info_outline, size: 16),
                        label: Text(_t('Details', 'விவரங்கள்')),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _launchUrl(scheme.applyUrl),
                        icon: const Icon(Icons.open_in_new, size: 16, color: Colors.white),
                        label: Text(
                          _t('Apply Online', 'விண்ணப்பி'),
                          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtherSchemesList(List<SchemeEvaluationResult> items) {
    if (items.isEmpty) {
      return Center(
        child: Text(_t('No other schemes found', 'பிற திட்டங்கள் எதுவும் இல்லை')),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final eval = items[index];
        final scheme = eval.scheme;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: Text(scheme.category.emoji, style: const TextStyle(fontSize: 24)),
            title: Text(_t(scheme.name, scheme.nameTamil), style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: Text(
              eval.disqualifications.isNotEmpty
                  ? eval.disqualifications.first
                  : scheme.description,
              style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade700),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.schemeDetail,
                arguments: scheme,
              );
            },
          ),
        );
      },
    );
  }
}
