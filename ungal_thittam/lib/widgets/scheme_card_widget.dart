
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/scheme_model.dart';

class SchemeCardWidget extends StatelessWidget {
  final SchemeModel scheme;
  final int index;
  final bool isTamil;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;

  const SchemeCardWidget({
    super.key,
    required this.scheme,
    required this.index,
    required this.isTamil,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
  });

  String _t(String en, String ta) => isTamil ? ta : en;

  @override
  Widget build(BuildContext context) {
    // Config: Category Badges (Best Match, High Benefit, Popular, Trending)
    final badgeConfigs = [
      {'label': 'Best Match', 'bg': const Color(0xFFFFF1F2), 'fg': const Color(0xFFE11D48)},
      {'label': 'High Benefit', 'bg': const Color(0xFFECFDF5), 'fg': const Color(0xFF059669)},
      {'label': 'Popular', 'bg': const Color(0xFFEFF6FF), 'fg': const Color(0xFF2563EB)},
      {'label': 'Trending', 'bg': const Color(0xFFF5F3FF), 'fg': const Color(0xFF7C3AED)},
    ];

    final badgeConfig = badgeConfigs[index % badgeConfigs.length];

    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeConfig['bg'] as Color,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _t(badgeConfig['label'] as String, 'பரிந்துரை'),
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: badgeConfig['fg'] as Color,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified, color: Colors.green, size: 10),
                        SizedBox(width: 2),
                        Text(
                          'Live',
                          style: TextStyle(fontSize: 9, color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: onToggleSave,
                child: Icon(
                  isSaved ? Icons.favorite : Icons.favorite_border_rounded,
                  size: 20,
                  color: isSaved ? AppColors.error : AppColors.textHint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: (badgeConfig['fg'] as Color).withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    scheme.category.emoji,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                _t(scheme.category.displayName, scheme.category.displayNameTamil),
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _t(scheme.name, scheme.nameTamil),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 34,
            child: Text(
              _t(scheme.description, scheme.descriptionTamil),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: AppColors.textSecondary,
                height: 1.35,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _t('View Details', 'விவரங்கள் பார்க்க'),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: badgeConfig['fg'] as Color,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 14,
                  color: badgeConfig['fg'] as Color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
