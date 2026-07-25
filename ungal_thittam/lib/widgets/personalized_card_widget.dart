import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/user_profile_model.dart';

class PersonalizedCardWidget extends StatelessWidget {
  final UserProfileModel? profile;
  final bool isTamil;
  final VoidCallback onTapGetStarted;

  const PersonalizedCardWidget({
    super.key,
    required this.profile,
    required this.isTamil,
    required this.onTapGetStarted,
  });

  String _t(String en, String ta) => isTamil ? ta : en;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          _t('Find Schemes for You', 'உங்களுக்கான திட்டங்கள்'),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF7ED),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _t('Personalized', 'தனிப்பயனாக்கம்'),
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _t(
                        'Answer a few questions to get the best matches',
                        'சிறந்த பொருத்தங்களைப் பெற சில கேள்விகளுக்கு பதிலளியுங்கள்',
                      ),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: onTapGetStarted,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _t('Get Started', 'தொடங்கு'),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_rounded, size: 14),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 5 Circular Icons Row (Age, Income, Occupation, Category, District)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ProfilePillItem(
                emoji: '👤',
                label: _t('Age', 'வயது'),
                value: profile != null && profile!.age > 0
                    ? '${profile!.age}'
                    : '21',
              ),
              _ProfilePillItem(
                emoji: '👛',
                label: _t('Income', 'வருமானம்'),
                value: profile != null && profile!.annualIncome > 0
                    ? '₹${(profile!.annualIncome / 100000).toStringAsFixed(1)}L'
                    : '₹2,00,000',
              ),
              _ProfilePillItem(
                emoji: '🎓',
                label: _t('Occupation', 'தொழில்'),
                value: profile?.occupation.isNotEmpty == true
                    ? profile!.occupation
                    : 'Student',
              ),
              _ProfilePillItem(
                emoji: '👥',
                label: _t('Category', 'வகை'),
                value: profile?.casteCategory.isNotEmpty == true
                    ? profile!.casteCode
                    : 'OBC',
              ),
              _ProfilePillItem(
                emoji: '📍',
                label: _t('District', 'மாவட்டம்'),
                value: profile?.district.isNotEmpty == true
                    ? profile!.district
                    : 'Madurai',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfilePillItem extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;

  const _ProfilePillItem({
    required this.emoji,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: const BoxDecoration(
            color: Color(0xFFF9FAFB),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: AppColors.textHint,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
