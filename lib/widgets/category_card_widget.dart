import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/scheme_model.dart';

class CategoryCardWidget extends StatelessWidget {
  final SchemeCategory category;
  final int count;
  final bool isTamil;
  final VoidCallback onTap;

  const CategoryCardWidget({
    super.key,
    required this.category,
    required this.count,
    required this.isTamil,
    required this.onTap,
  });

  String _t(String en, String ta) => isTamil ? ta : en;

  Color get _color {
    switch (category) {
      case SchemeCategory.education:
        return AppColors.educationColor;
      case SchemeCategory.farmer:
        return AppColors.farmerColor;
      case SchemeCategory.women:
        return AppColors.womenColor;
      case SchemeCategory.health:
        return AppColors.healthColor;
      case SchemeCategory.employment:
        return AppColors.employmentColor;
      case SchemeCategory.scholarship:
        return AppColors.scholarshipColor;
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  category.emoji,
                  style: const TextStyle(fontSize: 22),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _t(category.displayName, category.displayNameTamil),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$count ${isTamil ? "திட்டங்கள்" : "schemes"}',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.textHint,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textHint,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
