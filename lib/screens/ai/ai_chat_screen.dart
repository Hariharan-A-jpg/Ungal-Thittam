import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../providers/ai_provider.dart';
import '../../providers/profile_provider.dart';
import '../../services/ai_engine.dart';
import '../../services/voice_service.dart';
import '../../services/voice_response_sanitizer.dart';
import '../../widgets/voice_assistant_modal.dart';

class AIChatScreen extends StatefulWidget {
  const AIChatScreen({super.key});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  bool _isTamil = false;

  final List<String> _suggestions = [
    'Farmer schemes',
    'Student scholarships',
    'Women welfare',
    'Health insurance',
    'Employment schemes',
    'விவசாயி திட்டங்கள்',
    'மாணவர் உதவித்தொகை',
    'Show my recommendations',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send(String text) {
    if (text.trim().isEmpty) return;
    _controller.clear();
    final profile = context.read<ProfileProvider>().profile;
    context.read<AIProvider>().sendMessage(text, profile);
    Future.delayed(const Duration(milliseconds: 300), _scrollToBottom);
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  @override
  Widget build(BuildContext context) {
    final aiProvider = context.watch<AIProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                  child: Text('🤖', style: TextStyle(fontSize: 20))),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _t('AI Assistant', 'AI உதவியாளர்'),
                  style: GoogleFonts.notoSans(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  _t('Scheme Recommender', 'திட்ட பரிந்துரையாளர்'),
                  style: GoogleFonts.notoSans(
                      color: Colors.white.withOpacity(0.8), fontSize: 11),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _isTamil ? 'EN' : 'த',
                style: GoogleFonts.notoSans(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13),
              ),
            ),
            onPressed: () => setState(() => _isTamil = !_isTamil),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => context.read<AIProvider>().clearChat(),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Chat messages ─────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: aiProvider.messages.length +
                  (aiProvider.isTyping ? 1 : 0),
              itemBuilder: (ctx, i) {
                if (i == aiProvider.messages.length) {
                  return _TypingIndicator();
                }
                final msg = aiProvider.messages[i];
                return _ChatBubble(
                  message: msg,
                  isTamil: _isTamil,
                  onSchemeTap: (scheme) => Navigator.pushNamed(
                    context,
                    AppRoutes.schemeDetail,
                    arguments: scheme,
                  ),
                );
              },
            ),
          ),

          // ── Quick suggestion chips ────────────────────────────────────────
          if (!aiProvider.isTyping)
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _suggestions.length,
                itemBuilder: (ctx, i) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: Text(
                      _suggestions[i],
                      style: GoogleFonts.notoSans(
                          fontSize: 12, color: AppColors.primary),
                    ),
                    backgroundColor: AppColors.primary.withOpacity(0.08),
                    side:
                        BorderSide(color: AppColors.primary.withOpacity(0.3)),
                    onPressed: () => _send(_suggestions[i]),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 8),

          // ── Input bar ─────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: GoogleFonts.notoSans(fontSize: 15),
                    decoration: InputDecoration(
                      hintText: _t(
                        'Ask about any scheme...',
                        'திட்டங்களைப் பற்றி கேளுங்கள்...',
                      ),
                      hintStyle: GoogleFonts.notoSans(
                          color: AppColors.textHint, fontSize: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                            const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                            const BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(
                            color: AppColors.primary, width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                    onSubmitted: _send,
                    textInputAction: TextInputAction.send,
                  ),
                ),
                const SizedBox(width: 6),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.mic,
                        color: AppColors.primary, size: 20),
                  ),
                  onPressed: () => VoiceAssistantModal.show(context),
                  tooltip: _t('Tamil Voice Search', 'தமிழ் குரல் தேடல்'),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () => _send(_controller.text),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Chat Bubble ───────────────────────────────────────────────────────────────

class _ChatBubble extends StatelessWidget {
  final AIChatMessage message;
  final bool isTamil;
  final Function(dynamic) onSchemeTap;

  const _ChatBubble({
    required this.message,
    required this.isTamil,
    required this.onSchemeTap,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isUser) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                      child: Text('🤖', style: TextStyle(fontSize: 16))),
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isUser ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(isUser ? 18 : 4),
                      bottomRight: Radius.circular(isUser ? 4 : 18),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    message.text,
                    style: GoogleFonts.notoSans(
                      fontSize: 14,
                      color:
                          isUser ? Colors.white : AppColors.textPrimary,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
              if (!isUser) ...[
                const SizedBox(width: 4),
                IconButton(
                  icon: const Icon(Icons.volume_up_outlined,
                      color: AppColors.primary, size: 18),
                  onPressed: () {
                    final textToSpeak = message.voiceResponse ??
                        VoiceResponseSanitizer.sanitize(
                          message.text,
                          isTamil: isTamil,
                        );
                    VoiceService().speak(textToSpeak);
                  },
                  tooltip: isTamil ? 'பதிலை சப்தமாக படி' : 'Read aloud in Tamil',
                ),
              ],
              if (isUser) const SizedBox(width: 8),
            ],
          ),

          // Scheme result cards
          if (message.schemeResults.isNotEmpty) ...[
            const SizedBox(height: 10),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 40),
                itemCount: message.schemeResults.length,
                itemBuilder: (ctx, i) => _AISchemeCard(
                  result: message.schemeResults[i],
                  isTamil: isTamil,
                  onTap: () =>
                      onSchemeTap(message.schemeResults[i].scheme),
                ),
              ),
            ),
          ],

          if (!isUser && message.disclaimer != null) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(left: 40, right: 10),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade700, width: 0.8),
                ),
                child: Text(
                  message.disclaimer!,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.amber.shade900,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],

          Padding(
            padding: EdgeInsets.only(
                left: isUser ? 0 : 40, right: isUser ? 8 : 0, top: 4),
            child: Text(
              _formatTime(message.time),
              style: GoogleFonts.notoSans(
                  fontSize: 10, color: AppColors.textHint),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}

// ── AI Scheme Card ────────────────────────────────────────────────────────────

class _AISchemeCard extends StatelessWidget {
  final AISchemeResult result;
  final bool isTamil;
  final VoidCallback onTap;

  const _AISchemeCard(
      {required this.result, required this.isTamil, required this.onTap});

  Color get _confidenceColor {
    if (result.confidence >= 75) return AppColors.success;
    if (result.confidence >= 50) return AppColors.warning;
    return AppColors.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: _confidenceColor.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _confidenceColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome,
                          size: 11, color: _confidenceColor),
                      const SizedBox(width: 3),
                      Text(
                        '${result.confidence}% match',
                        style: GoogleFonts.notoSans(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: _confidenceColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  result.scheme.isCentral ? '🇮🇳' : '🏛️',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              isTamil ? result.scheme.nameTamil : result.scheme.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.notoSans(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: Text(
                isTamil
                    ? (result.matchReasonsTamil.isNotEmpty
                        ? result.matchReasonsTamil.first
                        : '')
                    : (result.matchReasons.isNotEmpty
                        ? result.matchReasons.first
                        : ''),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.notoSans(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.touch_app,
                    size: 12, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  isTamil ? 'விவரங்கள் காண' : 'View details',
                  style: GoogleFonts.notoSans(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Typing Indicator ──────────────────────────────────────────────────────────

class _TypingIndicator extends StatefulWidget {
  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Center(
                child: Text('🤖', style: TextStyle(fontSize: 16))),
          ),
          const SizedBox(width: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.06), blurRadius: 6)
              ],
            ),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(3, (i) {
                    final delay = i * 0.33;
                    final opacity =
                        ((_controller.value - delay) % 1.0).clamp(0.0, 1.0);
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.primary
                            .withOpacity(0.3 + opacity * 0.7),
                        shape: BoxShape.circle,
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
