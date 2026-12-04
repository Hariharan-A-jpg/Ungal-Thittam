import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../core/constants/app_routes.dart';
import '../providers/scheme_provider.dart';
import '../providers/profile_provider.dart';
import '../models/citizen_profile_model.dart';
import '../services/voice_service.dart';
import '../services/ai_engine.dart';
import '../services/voice_response_sanitizer.dart';
import '../services/spoken_tamil_normalizer.dart';
import '../screens/schemes/widgets/scheme_card.dart';

/// Accessibility-focused Tamil Voice Assistant Modal for rural users.
/// Supports listening in Tamil, processing AI scheme query, and speaking answers back in Tamil TTS.
class VoiceAssistantModal extends StatefulWidget {
  const VoiceAssistantModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const VoiceAssistantModal(),
    );
  }

  @override
  State<VoiceAssistantModal> createState() => _VoiceAssistantModalState();
}

class _VoiceAssistantModalState extends State<VoiceAssistantModal>
    with SingleTickerProviderStateMixin {
  final VoiceService _voiceService = VoiceService();
  final AIEngine _aiEngine = AIEngine();

  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;

  String _spokenText = '';
  String? _clarificationNotice;
  List<AISchemeResult> _matchedResults = [];
  bool _isProcessing = false;
  final bool _isTamil = true;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.28).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Auto-start listening on modal open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startListening();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _voiceService.stopListening();
    _voiceService.stopSpeaking();
    super.dispose();
  }

  void _startListening() {
    _voiceService.stopSpeaking();
    setState(() {
      _isProcessing = false;
    });

    _voiceService.startListening(
      onResult: (text, isFinal) {
        setState(() {
          _spokenText = text;
        });

        if (isFinal && text.trim().isNotEmpty) {
          _processVoiceQuery(text);
        }
      },
    );
  }

  void _processVoiceQuery(String query) async {
    _voiceService.stopListening();
    _voiceService.stopSpeaking();

    // 1. Check for low-confidence, corrupted audio or noise
    if (SpokenTamilNormalizer.isLowConfidenceOrNoise(query)) {
      final unclearMsg = VoiceResponseSanitizer.getUnclearSpeechResponse(isTamil: _isTamil);
      setState(() {
        _isProcessing = false;
        _clarificationNotice = unclearMsg;
      });
      _voiceService.speak(unclearMsg);
      return;
    }

    setState(() {
      _isProcessing = true;
      _clarificationNotice = null;
    });

    final profile = context.read<ProfileProvider>().profile;
    final baseProfile = profile != null
        ? CitizenProfileModel.fromUserProfile(profile)
        : const CitizenProfileModel();

    // 2. Normalize colloquial Tamil and extract demographic intent clues
    final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
      rawSpeech: query,
      existingProfile: baseProfile,
    );

    final effectiveProfile = analysis.updatedProfile.toUserProfileModel();
    final allSchemes = context.read<SchemeProvider>().allSchemes;

    // 3. Query Schemes using normalized query and effective profile
    final results = _aiEngine.querySchemes(
      analysis.normalizedQuery,
      effectiveProfile,
      availableSchemes: allSchemes,
    );

    setState(() {
      _matchedResults = results;
      _isProcessing = false;
    });

    // 4. Generate clean citizen-focused voice summary without technical AI jargon
    final speechText = VoiceResponseSanitizer.generateSpokenSummary(
      schemeNames: results.map((r) => _isTamil ? r.scheme.nameTamil : r.scheme.name).toList(),
      isTamil: _isTamil,
      userQuery: query,
    );
    _voiceService.speak(speechText);
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final isListening = _voiceService.isListening;
    final isSpeaking = _voiceService.isSpeaking;

    return Container(
      height: MediaQuery.of(context).size.height * 0.82,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          // Drag Handle & Header Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text('🎙️', style: TextStyle(fontSize: 22)),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isTamil ? 'தமிழ் குரல் உதவியாளர்' : 'Tamil Voice Assistant',
                              style: GoogleFonts.poppins(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              _isTamil ? 'குரல் மூலம் திட்டம் தேடவும்' : 'Speak to search schemes',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 20),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  // Animated Microphone Wave Ring
                  ScaleTransition(
                    scale: isListening ? _pulseAnimation : const AlwaysStoppedAnimation(1.0),
                    child: GestureDetector(
                      onTap: () {
                        if (isListening) {
                          _voiceService.stopListening();
                          if (_spokenText.isNotEmpty) {
                            _processVoiceQuery(_spokenText);
                          }
                        } else {
                          _startListening();
                        }
                      },
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: isListening
                              ? const LinearGradient(
                                  colors: [Color(0xFFFF5252), Color(0xFFFF1744)],
                                )
                              : AppColors.primaryGradient,
                          boxShadow: [
                            BoxShadow(
                              color: (isListening ? Colors.red : AppColors.primary)
                                  .withOpacity(0.35),
                              blurRadius: 20,
                              spreadRadius: isListening ? 6 : 2,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Icon(
                            isListening
                                ? Icons.mic
                                : isSpeaking
                                    ? Icons.volume_up
                                    : Icons.mic_none,
                            color: Colors.white,
                            size: 44,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Listening / Speaking Status Indicator
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      isListening
                          ? (_isTamil ? '🔴 கேட்கிறது... தமிழில் பேசுங்கள்' : '🔴 Listening... Speak now')
                          : isSpeaking
                              ? (_isTamil ? '🔊 பதில் கூறுகிறது...' : '🔊 Speaking answer...')
                              : _isProcessing
                                  ? (_isTamil ? '⏳ தேடுகிறது...' : '⏳ Searching...')
                                  : (_isTamil ? 'நுண்ணொலியை தொட்டு பேசுங்கள்' : 'Tap mic to speak'),
                      key: ValueKey('$isListening-$isSpeaking-$_isProcessing'),
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isListening
                            ? Colors.red
                            : isSpeaking
                                ? AppColors.primary
                                : AppColors.textSecondary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Live Spoken Transcript Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isListening ? AppColors.primary : Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.record_voice_over,
                                size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 6),
                            Text(
                              _isTamil ? 'நீங்கள் கூறியது:' : 'You said:',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _spokenText.isNotEmpty
                              ? '"$_spokenText"'
                              : (_isTamil
                                  ? 'உதாரணம்: "எனக்கு 50 வயதாகிறது, நான் விவசாயி, எனக்கு என்ன திட்டம் உள்ளது?"'
                                  : 'Example: "I am a 50 year old farmer in Tamil Nadu, what schemes are available?"'),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontStyle: _spokenText.isEmpty ? FontStyle.italic : FontStyle.normal,
                            color: _spokenText.isNotEmpty
                                ? AppColors.textPrimary
                                : AppColors.textHint,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Clarification notice banner for unclear speech
                  if (_clarificationNotice != null) ...[
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.amber.shade800, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _clarificationNotice!,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.amber.shade900,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Quick Suggested Tamil Speech Queries for Rural Citizens
                  if (_spokenText.isEmpty) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _isTamil ? '💡 பரிந்துரைக்கப்பட்ட கிராமப்புற கேள்விகள்:' : '💡 Suggested Voice Queries:',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _SuggestedChip(
                          label: '🌾 நான் விவசாயம் பண்றேன்',
                          onTap: () {
                            setState(() => _spokenText = 'நான் விவசாயம் பண்றேன்');
                            _processVoiceQuery('நான் விவசாயம் பண்றேன்');
                          },
                        ),
                        _SuggestedChip(
                          label: '🎓 என் பொண்ணு காலேஜ் படிக்கிறா',
                          onTap: () {
                            setState(() => _spokenText = 'என் பொண்ணு காலேஜ் படிக்கிறா');
                            _processVoiceQuery('என் பொண்ணு காலேஜ் படிக்கிறா');
                          },
                        ),
                        _SuggestedChip(
                          label: '💼 எனக்கு வேலை இல்ல',
                          onTap: () {
                            setState(() => _spokenText = 'எனக்கு வேலை இல்ல');
                            _processVoiceQuery('எனக்கு வேலை இல்ல');
                          },
                        ),
                        _SuggestedChip(
                          label: '🏠 வீடு கட்ட அரசு உதவி',
                          onTap: () {
                            setState(() => _spokenText = 'வீடு கட்ட அரசு உதவி');
                            _processVoiceQuery('வீடு கட்ட அரசு உதவி');
                          },
                        ),
                        _SuggestedChip(
                          label: '👴 60 வயசு முதியோர் உதவி',
                          onTap: () {
                            setState(() => _spokenText = '60 வயசு முதியோர் உதவி');
                            _processVoiceQuery('60 வயசு முதியோர் உதவி');
                          },
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Matched AI Scheme Results
                  if (_matchedResults.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _isTamil
                              ? '🎯 தகுதியான திட்டங்கள் (${_matchedResults.length})'
                              : '🎯 Eligible Schemes (${_matchedResults.length})',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        if (_voiceService.isSpeaking)
                          IconButton(
                            icon: const Icon(Icons.stop_circle, color: Colors.red),
                            onPressed: () => _voiceService.stopSpeaking(),
                          )
                        else
                          IconButton(
                            icon: const Icon(Icons.volume_up, color: AppColors.primary),
                            onPressed: () {
                              final speechText = VoiceResponseSanitizer.generateSpokenSummary(
                                schemeNames: _matchedResults.map((r) => _isTamil ? r.scheme.nameTamil : r.scheme.name).toList(),
                                isTamil: _isTamil,
                              );
                              _voiceService.speak(speechText);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _matchedResults.length > 3 ? 3 : _matchedResults.length,
                      itemBuilder: (context, i) {
                        final res = _matchedResults[i];
                        final scheme = res.scheme;
                        final isSaved = profileProvider.isSchemeSelected(scheme.id);

                        return Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                                          ? 'தகுதி: ${res.matchReasonsTamil.join(" • ")}'
                                          : 'Eligible: ${res.matchReasons.join(" • ")}',
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.success,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SchemeCard(
                              scheme: scheme,
                              isTamil: _isTamil,
                              isSaved: isSaved,
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.schemeDetail,
                                  arguments: scheme,
                                );
                              },
                              onSave: () => profileProvider.toggleSaveScheme(scheme.id),
                            ),
                            const SizedBox(height: 12),
                          ],
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestedChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SuggestedChip({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      backgroundColor: AppColors.primary.withOpacity(0.08),
      labelStyle: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.primary.withOpacity(0.2)),
      ),
    );
  }
}
