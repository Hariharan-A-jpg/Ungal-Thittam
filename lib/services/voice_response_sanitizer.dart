/// Dedicated Voice Response Sanitizer for Ungal Thittam
/// Ensures Text-To-Speech (TTS) never reads technical AI processing,
/// internal RAG details, database schemas, URLs, or markdown syntax.
/// Produces short, natural, conversational spoken sentences in Tamil or English.
class VoiceResponseSanitizer {
  // Technical AI / RAG / Internal terms that must NEVER be spoken
  static final List<RegExp> _technicalPatterns = [
    RegExp(r'\b(rag|r\.a\.g|r-a-g)\b', caseSensitive: false),
    RegExp(r'\bretrieval[\w-]*\b', caseSensitive: false),
    RegExp(r'\bretrieved[\w-]*\b', caseSensitive: false),
    RegExp(r'\bvector[\w-]*\b', caseSensitive: false),
    RegExp(r'\bembedding[\w-]*\b', caseSensitive: false),
    RegExp(r'\bchroma[\w-]*\b', caseSensitive: false),
    RegExp(r'\bknowledge[\s_-]*base\b', caseSensitive: false),
    RegExp(r'\beligibility[\s_-]*engine\b', caseSensitive: false),
    RegExp(r'\bconfidence[\s_-]*score\b', caseSensitive: false),
    RegExp(r'\branking\b', caseSensitive: false),
    RegExp(r'\btop[- ]?k\b', caseSensitive: false),
    RegExp(r'\bllm\b', caseSensitive: false),
    RegExp(r'\bai[\s_-]*model\b', caseSensitive: false),
    RegExp(r'\bprompt[\w-]*\b', caseSensitive: false),
    RegExp(r'\bdatabase\b', caseSensitive: false),
    RegExp(r'\bapi[\w-]*\b', caseSensitive: false),
    RegExp(r'\bbackend\b', caseSensitive: false),
    RegExp(r'\bjson\b', caseSensitive: false),
    RegExp(r'\bpayload\b', caseSensitive: false),
    RegExp(r'\bsystem[\s_-]*instruction\b', caseSensitive: false),
    RegExp(r'\bdeveloper[\s_-]*instruction\b', caseSensitive: false),
    // Tamil transliterations of technical terms
    RegExp(r'ஆர்\.?ஏ\.?ஜி', caseSensitive: false),
    RegExp(r'வெக்டர்', caseSensitive: false),
    RegExp(r'தரவுத்தளம்', caseSensitive: false),
    RegExp(r'டேட்டாபேஸ்', caseSensitive: false),
    RegExp(r'எஞ்சின்', caseSensitive: false),
    RegExp(r'மாதிரி', caseSensitive: false),
    RegExp(r'ஏபிஐ', caseSensitive: false),
    RegExp(r'ப்ராம்ப்ட்', caseSensitive: false),
  ];

  /// Cleans raw text for Text-to-Speech execution
  static String sanitize(String rawText, {bool isTamil = false}) {
    if (rawText.trim().isEmpty) return '';

    String text = rawText;

    // 1. Remove URLs (http, https, www, .gov.in, etc.)
    text = text.replaceAll(RegExp(r'https?:\/\/\S+|www\.\S+'), '');
    text = text.replaceAll(RegExp(r'\b[\w\.-]+\.(gov|in|org|com|edu)\S*'), '');

    // 2. Remove Markdown links [Text](url) -> keep only Text
    text = text.replaceAllMapped(RegExp(r'\[([^\]]+)\]\([^\)]+\)'), (m) => m.group(1) ?? '');

    // 3. Remove Markdown headings (e.g. ### Title)
    text = text.replaceAll(RegExp(r'^#{1,6}\s+', multiLine: true), '');

    // 4. Remove Markdown bold, italic, strikethrough, inline code
    text = text.replaceAll(RegExp(r'[*_~`#]'), '');

    // 5. Remove bullet points, arrows, symbols
    text = text.replaceAll(RegExp(r'^[ \t]*[-*•■▪►→]\s*', multiLine: true), '');
    text = text.replaceAll(RegExp(r'[•■▪►→★☆✔✓⚠️🤖🔍🎯📍💰🌾🚜]'), '');

    // 6. Remove JSON-like brackets and structures
    text = text.replaceAll(RegExp(r'\{[^}]*\}'), '');

    // 7. Remove parenthetical source or citation notes like (Source: ...), [1], [2]
    text = text.replaceAll(RegExp(r'\(\s*(?:source|ஆதாரம்)[^)]*\)', caseSensitive: false), '');
    text = text.replaceAll(RegExp(r'\[\d+\]'), '');

    // 8. Remove all technical AI / RAG / database jargon
    for (final pattern in _technicalPatterns) {
      text = text.replaceAll(pattern, '');
    }

    // 9. Clean up double spaces, hanging commas, and excess newlines
    text = text.replaceAll(RegExp(r'[,;:\s]+[,;:]'), ',');
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();

    // 10. Clean up empty brackets or dangling punctuation
    text = text.replaceAll(RegExp(r'\(\s*\)'), '');
    text = text.replaceAll(RegExp(r'^[,\.\s]+'), '');

    return text.trim();
  }

  /// Generates a short, natural spoken summary suitable for citizen ears
  static String generateSpokenSummary({
    required List<String> schemeNames,
    required bool isTamil,
    String? userQuery,
    String? primaryReason,
  }) {
    if (schemeNames.isEmpty) {
      return isTamil
          ? 'மன்னிக்கவும், நீங்கள் கேட்டதற்கு தற்போது அரசு திட்டங்கள் எதுவும் கிடைக்கவில்லை. உங்கள் தகவல்களை மாற்றி மீண்டும் கேளுங்கள்.'
          : 'Sorry, no matching government schemes were found. Please try modifying your details.';
    }

    final count = schemeNames.length;
    final topScheme = schemeNames.first;

    if (isTamil) {
      if (count == 1) {
        return 'உங்களுக்கு "$topScheme" பொருந்த வாய்ப்பு உள்ளது. விண்ணப்பிக்கும் விவரங்களை திரையில் பார்க்கலாம்.';
      } else {
        return 'உங்களுக்கு "$topScheme" உட்பட $count அரசு திட்டங்கள் பொருந்த வாய்ப்பு உள்ளது. முழு விவரங்களை திரையில் பார்க்கலாம்.';
      }
    } else {
      if (count == 1) {
        return 'You may be eligible for "$topScheme". You can view the application details on your screen.';
      } else {
        return 'Found $count government schemes that may suit you, including "$topScheme". Please check your screen for full details.';
      }
    }
  }

  /// Spoken response when speech recognition was unclear / noisy
  static String getUnclearSpeechResponse({required bool isTamil}) {
    return isTamil
        ? 'மன்னிக்கவும், நீங்கள் சொன்னது சரியாக கேட்கவில்லை. இன்னொரு முறை சொல்ல முடியுமா?'
        : 'Sorry, I could not hear that clearly. Could you please say that again?';
  }

  /// Spoken response when system encountered an error
  static String getErrorSpeechResponse({required bool isTamil}) {
    return isTamil
        ? 'மன்னிக்கவும், இப்போது தகவலை பெறுவதில் சிக்கல் உள்ளது. சிறிது நேரம் கழித்து முயற்சி செய்யுங்கள்.'
        : 'Sorry, unable to retrieve scheme information right now. Please try again in a moment.';
  }
}
