import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../models/scheme_model.dart';
import '../../providers/scheme_provider.dart';
import '../../providers/profile_provider.dart';
import 'widgets/scheme_card.dart';

class CategorySchemesScreen extends StatefulWidget {
  final SchemeCategory category;
  const CategorySchemesScreen({super.key, required this.category});

  @override
  State<CategorySchemesScreen> createState() => _CategorySchemesScreenState();
}

class _CategorySchemesScreenState extends State<CategorySchemesScreen> {
  bool _isTamil = false;

  Color get _categoryColor {
    switch (widget.category) {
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
    final schemeProvider = context.watch<SchemeProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final schemes =
        schemeProvider.getSchemesByCategory(widget.category);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: _categoryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.category.emoji} ${_isTamil ? widget.category.displayNameTamil : widget.category.displayName}',
          style: GoogleFonts.notoSans(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _isTamil ? 'EN' : 'தமிழ்',
                style: GoogleFonts.notoSans(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12),
              ),
            ),
            onPressed: () => setState(() => _isTamil = !_isTamil),
          ),
        ],
      ),
      body: Column(
        children: [
          // Header banner
          Container(
            color: _categoryColor,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Row(
              children: [
                Text(
                  widget.category.emoji,
                  style: const TextStyle(fontSize: 40),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${schemes.length} Schemes',
                      style: GoogleFonts.notoSans(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      _isTamil
                          ? '${widget.category.displayNameTamil} திட்டங்கள்'
                          : '${widget.category.displayName} Schemes',
                      style: GoogleFonts.notoSans(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Scheme list
          Expanded(
            child: schemes.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(widget.category.emoji,
                            style: const TextStyle(fontSize: 48)),
                        const SizedBox(height: 12),
                        Text(
                          'No schemes in this category yet',
                          style: GoogleFonts.notoSans(
                              color: AppColors.textSecondary, fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    itemCount: schemes.length,
                    itemBuilder: (ctx, i) {
                      final scheme = schemes[i];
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
    );
  }
}
