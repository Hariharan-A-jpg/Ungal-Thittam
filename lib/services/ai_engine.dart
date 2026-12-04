import '../models/scheme_model.dart';
import '../models/user_profile_model.dart';
import '../data/schemes_data.dart';
import 'scheme_vector_store_service.dart';
import 'voice_response_sanitizer.dart';

/// Result from AI engine — scheme + match confidence (0–100)
class AISchemeResult {
  final SchemeModel scheme;
  final int confidence; // 0–100
  final List<String> matchReasons;
  final List<String> matchReasonsTamil;

  const AISchemeResult({
    required this.scheme,
    required this.confidence,
    required this.matchReasons,
    required this.matchReasonsTamil,
  });
}

/// AI chat message
class AIChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;
  final List<AISchemeResult> schemeResults;
  final String? disclaimer;
  final String? ragContextSummary;
  final String? voiceResponse;

  AIChatMessage({
    required this.text,
    required this.isUser,
    this.schemeResults = const [],
    this.disclaimer,
    this.ragContextSummary,
    this.voiceResponse,
  }) : time = DateTime.now();
}

class AIEngine {
  final SchemeVectorStoreService _vectorStoreService = SchemeVectorStoreService();
  bool _vectorStoreInitialized = false;

  static const String fallbackDisclaimerEn =
      '⚠️ Disclaimer: Government scheme rules, benefits, and deadlines change frequently. Always verify details with the official government portal before applying.';
  static const String fallbackDisclaimerTa =
      '⚠️ அறிவிப்பு: அரசு திட்டங்களின் விதிகள் மற்றும் காலக்கெடு அடிக்கடி மாறக்கூடும். விண்ணப்பிக்கும் முன் அதிகாரப்பூர்வ அரசு இணையதளத்தில் சரிபார்க்கவும்.';

  void _ensureVectorStore(List<SchemeModel> schemes) {
    if (!_vectorStoreInitialized || !_vectorStoreService.isIndexed) {
      _vectorStoreService.indexSchemes(schemes);
      _vectorStoreInitialized = true;
    }
  }

  // ── Profile-based Strict 100% Eligibility Recommendations ─────────────────

  List<AISchemeResult> getRecommendations(UserProfileModel profile, {List<SchemeModel>? availableSchemes}) {
    final pool = (availableSchemes ?? SchemesData.allSchemes)
        .where((s) => !s.isExpired)
        .toList();

    if (!profile.isProfileComplete) {
      // Rule: DO NOT guess missing data. DO NOT recommend general or popular schemes.
      // Return only schemes that explicitly have zero restrictions for unverified profiles.
      return pool
          .where((s) =>
              s.targetGender == null &&
              s.minAge == null &&
              s.maxAge == null &&
              s.maxIncome == null &&
              s.forStudent != true &&
              s.forFarmer != true &&
              (s.targetCastes == null || s.targetCastes!.isEmpty) &&
              (s.targetOccupations == null || s.targetOccupations!.isEmpty))
          .map((s) => AISchemeResult(
                scheme: s,
                confidence: 100,
                matchReasons: ['100% Universal Open Scheme'],
                matchReasonsTamil: ['100% அனைவருக்கும் திறந்த திட்டம்'],
              ))
          .toList();
    }

    final results = <AISchemeResult>[];

    for (final scheme in pool) {
      final result = _evaluate(scheme, profile);
      if (result != null) results.add(result);
    }

    results.sort((a, b) => b.confidence.compareTo(a.confidence));
    return results;
  }

  /// Evaluates scheme against ALL user profile eligibility conditions.
  /// Enforces Strict AND logic: If even ONE condition fails → DO NOT include (return null).
  AISchemeResult? _evaluate(SchemeModel scheme, UserProfileModel profile) {
    // 0. Direct Apply Link Check (STRICT RULE: DO NOT return schemes without official applyLink)
    if (scheme.applyLink.isEmpty || !scheme.applyLink.toLowerCase().startsWith('http')) {
      return null;
    }

    // 1. Expiry Check
    if (scheme.isExpired) return null;

    final reasons = <String>[];
    final reasonsTamil = <String>[];

    // 2. Gender Condition
    if (scheme.targetGender != null && scheme.targetGender != 'any') {
      if (scheme.targetGender == 'female' && !profile.isFemale) return null;
      if (scheme.targetGender == 'male' && !profile.isMale) return null;
      reasons.add('Gender Eligible (${profile.gender})');
      reasonsTamil.add('பாலினம் தகுதியுடையது (${profile.gender})');
    }

    // 3. Age Range Condition (DO NOT guess missing data)
    if (scheme.minAge != null || scheme.maxAge != null) {
      if (profile.age <= 0) return null; // Missing age fails strict requirement
      if (scheme.minAge != null && profile.age < scheme.minAge!) return null;
      if (scheme.maxAge != null && profile.age > scheme.maxAge!) return null;
      reasons.add('Age Eligible (${profile.age} yrs)');
      reasonsTamil.add('வயது தகுதியுடையது (${profile.age} வயது)');
    }

    // 4. Annual Income Limit Condition
    if (scheme.maxIncome != null) {
      if (profile.annualIncome > scheme.maxIncome!) return null;
      reasons.add('Income Eligible (₹${profile.annualIncome} <= ₹${scheme.maxIncome})');
      reasonsTamil.add('வருமான தகுதியுடையது (₹${profile.annualIncome} <= ₹${scheme.maxIncome})');
    }

    // 5. Occupation Condition
    if (scheme.forStudent == true && !profile.isStudent) return null;
    if (scheme.forFarmer == true && !profile.isFarmer) return null;
    if (scheme.targetOccupations != null && scheme.targetOccupations!.isNotEmpty) {
      final occLower = profile.occupation.toLowerCase();
      final matchesOcc = scheme.targetOccupations!.any((o) => occLower.contains(o.toLowerCase()));
      if (!matchesOcc) return null;
      reasons.add('Occupation Eligible (${profile.occupation})');
      reasonsTamil.add('தொழில் தகுதியுடையது (${profile.occupation})');
    } else if (scheme.forStudent == true) {
      reasons.add('Student Eligible');
      reasonsTamil.add('மாணவர் தகுதியுடையது');
    } else if (scheme.forFarmer == true) {
      reasons.add('Farmer Eligible');
      reasonsTamil.add('விவசாயி தகுதியுடையது');
    }

    // 6. Category / Caste Condition
    if (scheme.targetCastes != null && scheme.targetCastes!.isNotEmpty) {
      final caste = profile.casteCode;
      final isEligibleCaste = scheme.targetCastes!.contains(caste) ||
          scheme.targetCastes!.contains('General') ||
          scheme.targetCastes!.contains('All');
      if (!isEligibleCaste) return null;
      reasons.add('Category Eligible ($caste)');
      reasonsTamil.add('வகை தகுதியுடையது ($caste)');
    }

    // All conditions satisfied 100%
    if (reasons.isEmpty) {
      reasons.add('100% Fully Eligible');
      reasonsTamil.add('100% முழு தகுதியுடையது');
    }

    return AISchemeResult(
      scheme: scheme,
      confidence: 100, // 100% Strict Verified Eligibility
      matchReasons: reasons,
      matchReasonsTamil: reasonsTamil,
    );
  }

  // ── RAG-Enhanced Natural Language Query Matching ─────────────────────────

  List<AISchemeResult> querySchemes(String query, UserProfileModel? profile, {List<SchemeModel>? availableSchemes}) {
    final pool = (availableSchemes ?? SchemesData.allSchemes)
        .where((s) => !s.isExpired)
        .toList();

    _ensureVectorStore(pool);

    // 1. Perform RAG Vector Similarity Search
    final vectorMatches = _vectorStoreService.similaritySearch(query, topK: 6);
    final vectorMatchIds = vectorMatches.map((e) => e.id).toSet();

    final q = query.toLowerCase();
    final results = <AISchemeResult>[];

    // Intent detection keywords
    final isFarmerQuery = _containsAny(q, [
      'farmer', 'farm', 'agriculture', 'crop', 'விவசாய', 'விவசாயி', 'பயிர்'
    ]);
    final isStudentQuery = _containsAny(q, [
      'student', 'study', 'school', 'college', 'scholarship', 'education',
      'மாணவர்', 'கல்வி', 'பள்ளி', 'கல்லூரி', 'உதவித்தொகை'
    ]);
    final isWomenQuery = _containsAny(q, [
      'women', 'woman', 'girl', 'female', 'mother', 'பெண்', 'மகளிர்', 'அம்மா'
    ]);
    final isHealthQuery = _containsAny(q, [
      'health', 'hospital', 'medical', 'insurance', 'doctor', 'medicine',
      'சுகாதாரம்', 'மருத்துவம்', 'காப்பீடு'
    ]);
    final isEmploymentQuery = _containsAny(q, [
      'job', 'work', 'employment', 'business', 'loan', 'skill', 'training',
      'வேலை', 'தொழில்', 'கடன்', 'பயிற்சி'
    ]);
    final isIncomeQuery = _containsAny(q, [
      'poor', 'income', 'bpl', 'money', 'financial', 'ஏழை', 'வருமானம்', 'நிதி'
    ]);

    for (final scheme in pool) {
      int score = 0;
      final reasons = <String>[];
      final reasonsTamil = <String>[];

      // Direct Vector Store match bonus (Internal RAG ranking - keep user reasons clean)
      if (vectorMatchIds.contains(scheme.id)) {
        score += 45;
        reasons.add('Matched with your requirements');
        reasonsTamil.add('உங்கள் தேவைகளுடன் பொருந்துகிறது');
      }

      // Direct name/description match
      final nameLower = scheme.name.toLowerCase();
      final descLower = scheme.description.toLowerCase();
      final tagsLower = scheme.tags.map((t) => t.toLowerCase()).toList();

      if (nameLower.contains(q) || scheme.nameTamil.contains(q)) {
        score += 50;
        reasons.add('Direct name match');
        reasonsTamil.add('நேரடி பெயர் பொருத்தம்');
      } else if (descLower.contains(q)) {
        score += 30;
        reasons.add('Description match');
        reasonsTamil.add('விளக்கம் பொருத்தம்');
      }

      for (final tag in tagsLower) {
        if (q.contains(tag) || tag.contains(q)) {
          score += 20;
          break;
        }
      }

      // Intent-based scoring
      if (isFarmerQuery && scheme.category == SchemeCategory.farmer) {
        score += 40;
        reasons.add('Farmer scheme');
        reasonsTamil.add('விவசாயி திட்டம்');
      }
      if (isStudentQuery &&
          (scheme.category == SchemeCategory.education ||
              scheme.category == SchemeCategory.scholarship)) {
        score += 40;
        reasons.add('Education/Scholarship scheme');
        reasonsTamil.add('கல்வி/உதவித்தொகை திட்டம்');
      }
      if (isWomenQuery && scheme.category == SchemeCategory.women) {
        score += 40;
        reasons.add('Women welfare scheme');
        reasonsTamil.add('மகளிர் நலத் திட்டம்');
      }
      if (isHealthQuery && scheme.category == SchemeCategory.health) {
        score += 40;
        reasons.add('Health scheme');
        reasonsTamil.add('சுகாதார திட்டம்');
      }
      if (isEmploymentQuery && scheme.category == SchemeCategory.employment) {
        score += 40;
        reasons.add('Employment scheme');
        reasonsTamil.add('வேலைவாய்ப்பு திட்டம்');
      }
      if (isIncomeQuery && scheme.maxIncome != null) {
        score += 20;
        reasons.add('Income-based scheme');
        reasonsTamil.add('வருமான அடிப்படை திட்டம்');
      }

      // Strict Profile Eligibility Filter: If user profile is available, DISQUALIFY if ANY condition fails
      if (profile != null && profile.isProfileComplete) {
        final profileResult = _evaluate(scheme, profile);
        if (profileResult == null) {
          continue; // Disqualify completely if any single eligibility condition fails
        }
      }

      if (score > 0) {
        final confidence = score.clamp(0, 100);
        results.add(AISchemeResult(
          scheme: scheme,
          confidence: confidence,
          matchReasons: reasons.isEmpty ? ['Relevant to your query'] : reasons,
          matchReasonsTamil: reasonsTamil.isEmpty
              ? ['உங்கள் கேள்விக்கு பொருத்தமானது']
              : reasonsTamil,
        ));
      }
    }

    results.sort((a, b) => b.confidence.compareTo(a.confidence));
    return results.take(6).toList();
  }

  // ── AI Chat Response Generator ────────────────────────────────────────────

  AIChatMessage generateResponse(
      String userMessage, UserProfileModel? profile, {List<SchemeModel>? availableSchemes}) {
    final q = userMessage.toLowerCase().trim();
    final isTamil = _isTamilScript(userMessage);
    final disclaimer = isTamil ? fallbackDisclaimerTa : fallbackDisclaimerEn;

    // Greeting
    if (_containsAny(q, ['hello', 'hi', 'hey', 'வணக்கம்', 'நமஸ்கார்'])) {
      return AIChatMessage(
        text: isTamil
            ? 'வணக்கம்! 👋 நான் உங்கள் திட்டம் AI உதவியாளர். தமிழ்நாடு அரசு நேரலை திட்டங்களைப் பற்றி கேளுங்கள்!'
            : 'Hello! 👋 I\'m your Ungal Thittam AI assistant. Ask me about updated Tamil Nadu government schemes!',
        voiceResponse: isTamil
            ? 'வணக்கம். அரசு நலத்திட்டங்கள் பற்றி என்னிடம் கேட்கலாம்.'
            : 'Hello. You can ask me about Tamil Nadu government schemes.',
        isUser: false,
        disclaimer: disclaimer,
      );
    }

    // Profile-based recommendation request
    if (_containsAny(q, [
      'recommend', 'suitable', 'eligible', 'for me', 'my schemes',
      'பரிந்துரை', 'தகுதி', 'என்னுக்கு', 'எனக்கு'
    ])) {
      if (profile == null || !profile.isProfileComplete) {
        return AIChatMessage(
          text: isTamil
              ? '⚠️ உங்கள் சுயவிவரம் பூர்த்தி செய்யவில்லை. சரியான பரிந்துரைகளுக்கு முதலில் சுயவிவரம் நிரப்புங்கள்.'
              : '⚠️ Your profile is incomplete. Please complete your profile first to get accurate recommendations.',
          voiceResponse: isTamil
              ? 'சரியான திட்டங்களை அறிய முதலில் சுயவிவரத்தை நிரப்புங்கள்.'
              : 'Please complete your profile to get accurate scheme recommendations.',
          isUser: false,
          disclaimer: disclaimer,
        );
      }
      final results = getRecommendations(profile, availableSchemes: availableSchemes);
      final top = results.take(5).toList();
      final schemeTitles = top.map((r) => isTamil ? r.scheme.nameTamil : r.scheme.name).toList();
      return AIChatMessage(
        text: isTamil
            ? '🤖 உங்கள் சுயவிவரம் அடிப்படையில் ${top.length} தகுதியான புதிய திட்டங்கள் பரிந்துரைக்கப்படுகின்றன:'
            : '🤖 Based on your updated profile, here are ${top.length} recommended active schemes:',
        voiceResponse: VoiceResponseSanitizer.generateSpokenSummary(
          schemeNames: schemeTitles,
          isTamil: isTamil,
        ),
        isUser: false,
        schemeResults: top,
        disclaimer: disclaimer,
      );
    }

    // Scheme search by query with RAG context
    final pool = availableSchemes ?? SchemesData.allSchemes;
    _ensureVectorStore(pool);
    final ragSummary = _vectorStoreService.buildRagContext(userMessage);

    final queryResults = querySchemes(userMessage, profile, availableSchemes: availableSchemes);
    if (queryResults.isNotEmpty) {
      final schemeTitles = queryResults.map((r) => isTamil ? r.scheme.nameTamil : r.scheme.name).toList();
      return AIChatMessage(
        text: isTamil
            ? '🔍 "$userMessage" க்கு ${queryResults.length} தகுதியான நேரலை திட்டங்கள் கண்டறியப்பட்டன:'
            : '🔍 Found ${queryResults.length} live verified schemes for "$userMessage":',
        voiceResponse: VoiceResponseSanitizer.generateSpokenSummary(
          schemeNames: schemeTitles,
          isTamil: isTamil,
          userQuery: userMessage,
        ),
        isUser: false,
        schemeResults: queryResults,
        disclaimer: disclaimer,
        ragContextSummary: ragSummary,
      );
    }

    // Fallback
    return AIChatMessage(
      text: isTamil
          ? '😕 மன்னிக்கவும், "$userMessage" க்கு பொருத்தமான திட்டங்கள் கண்டறியவில்லை. "விவசாயி", "மாணவர்", "மகளிர்", "சுகாதாரம்" போன்ற சொற்களைப் பயன்படுத்தி தேடுங்கள்.'
          : '😕 Sorry, no eligible schemes found for "$userMessage". Try different keywords like "farmer", "student", "women", "health".',
      voiceResponse: isTamil
          ? 'மன்னிக்கவும், பொருத்தமான திட்டங்கள் கிடைக்கவில்லை. விவசாயி அல்லது மாணவர் போன்ற விவரங்களை கூறி மீண்டும் கேளுங்கள்.'
          : 'Sorry, no matching schemes were found. Please try with keywords like farmer or student.',
      isUser: false,
      disclaimer: disclaimer,
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  bool _containsAny(String text, List<String> keywords) =>
      keywords.any((k) => text.contains(k));

  bool _isTamilScript(String text) =>
      text.runes.any((r) => r >= 0x0B80 && r <= 0x0BFF);
}

