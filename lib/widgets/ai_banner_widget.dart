import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class AiBannerWidget extends StatelessWidget {
  final bool isTamil;
  final VoidCallback onTapAskAI;

  const AiBannerWidget({
    super.key,
    required this.isTamil,
    required this.onTapAskAI,
  });

  String _t(String en, String ta) => isTamil ? ta : en;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.aiBannerGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFA7F3D0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF059669).withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _t('Not sure which scheme is best?',
                      'எந்த திட்டம் சிறந்தது என்று தெரியவில்லையா?'),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF065F46),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _t(
                    'Let our AI Assistant recommend the right schemes for you based on your profile.',
                    'உங்கள் சுயவிவரம் அடிப்படையில் சரியான திட்டங்களை எங்கள் AI உதவியாளர் பரிந்துரைக்கட்டும்.',
                  ),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF047857),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: onTapAskAI,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF059669),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _t('Ask AI Assistant', 'AI உதவியாளரிடம் கேளுங்கள்'),
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Cute Robot Illustration
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFD1FAE5),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF059669).withOpacity(0.12),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Center(
              child: Text('🤖', style: TextStyle(fontSize: 40)),
            ),
          ),
        ],
      ),
    );
  }
}
