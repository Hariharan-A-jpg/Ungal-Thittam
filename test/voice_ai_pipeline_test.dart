import 'package:flutter_test/flutter_test.dart';
import 'package:ungal_thittam/models/citizen_profile_model.dart';
import 'package:ungal_thittam/services/voice_response_sanitizer.dart';
import 'package:ungal_thittam/services/spoken_tamil_normalizer.dart';

void main() {
  group('VoiceResponseSanitizer Tests', () {
    test('removes technical AI and RAG jargon completely', () {
      const rawInput =
          'Based on the retrieved RAG context and vector embeddings, 3 schemes were found. '
          'The eligibility engine determined that you are potentially eligible for Scheme X. '
          'Our AI model searched the knowledge base database via API.';

      final sanitized = VoiceResponseSanitizer.sanitize(rawInput, isTamil: false);

      expect(sanitized.toLowerCase().contains('rag'), isFalse);
      expect(sanitized.toLowerCase().contains('vector'), isFalse);
      expect(sanitized.toLowerCase().contains('embedding'), isFalse);
      expect(sanitized.toLowerCase().contains('retrieved'), isFalse);
      expect(sanitized.toLowerCase().contains('eligibility engine'), isFalse);
      expect(sanitized.toLowerCase().contains('knowledge base'), isFalse);
      expect(sanitized.toLowerCase().contains('database'), isFalse);
      expect(sanitized.toLowerCase().contains('ai model'), isFalse);
      expect(sanitized.toLowerCase().contains('api'), isFalse);
    });

    test('removes Tamil transliterated technical words', () {
      const rawTamilInput =
          'ஆர்.ஏ.ஜி மற்றும் வெக்டர் தரவுத்தளம் மூலம் பெறப்பட்ட சூழலின் அடிப்படையில், தகுதி எஞ்சின் சரிபார்த்தது.';

      final sanitized = VoiceResponseSanitizer.sanitize(rawTamilInput, isTamil: true);

      expect(sanitized.contains('ஆர்.ஏ.ஜி'), isFalse);
      expect(sanitized.contains('வெக்டர்'), isFalse);
      expect(sanitized.contains('தரவுத்தளம்'), isFalse);
      expect(sanitized.contains('எஞ்சின்'), isFalse);
    });

    test('removes URLs and Markdown formatting', () {
      const markdownInput =
          '### Relevant Schemes\n'
          '* **Moovalur Ramamirtham Ammaiyar Scheme**\n'
          '- Benefits: ₹1000 per month\n'
          'Apply at [Official Portal](https://www.tnega.tn.gov.in/schemes) or visit https://tn.gov.in.';

      final sanitized = VoiceResponseSanitizer.sanitize(markdownInput, isTamil: false);

      expect(sanitized.contains('###'), isFalse);
      expect(sanitized.contains('**'), isFalse);
      expect(sanitized.contains('*'), isFalse);
      expect(sanitized.contains('https://'), isFalse);
      expect(sanitized.contains('http://'), isFalse);
      expect(sanitized.contains('.gov.in'), isFalse);
    });

    test('generates clean natural spoken summary for single scheme', () {
      final spokenSummary = VoiceResponseSanitizer.generateSpokenSummary(
        schemeNames: ['கலைஞர் மகளிர் உரிமைத் திட்டம்'],
        isTamil: true,
      );

      expect(spokenSummary.contains('கலைஞர் மகளிர் உரிமைத் திட்டம்'), isTrue);
      expect(spokenSummary.contains('https://'), isFalse);
      expect(spokenSummary.toLowerCase().contains('rag'), isFalse);
      expect(spokenSummary.contains('திரையில் பார்க்கலாம்'), isTrue);
    });

    test('generates conversational multi-scheme spoken summary', () {
      final summaryTa = VoiceResponseSanitizer.generateSpokenSummary(
        schemeNames: ['புதுமைப் பெண் திட்டம்', 'உழவர் பாதுகாப்புத் திட்டம்'],
        isTamil: true,
      );

      expect(summaryTa.contains('2 அரசு திட்டங்கள்'), isTrue);
      expect(summaryTa.contains('புதுமைப் பெண் திட்டம்'), isTrue);
      expect(summaryTa.contains('திரையில் பார்க்கலாம்'), isTrue);
      expect(summaryTa.contains('https'), isFalse);
      expect(summaryTa.toLowerCase().contains('rag'), isFalse);
    });

    test('generates clean fallback for empty scheme list', () {
      final emptySummary = VoiceResponseSanitizer.generateSpokenSummary(
        schemeNames: [],
        isTamil: true,
      );

      expect(emptySummary.contains('மன்னிக்கவும்'), isTrue);
      expect(emptySummary.toLowerCase().contains('rag'), isFalse);
    });
  });

  group('SpokenTamilNormalizer Tests', () {
    test('classifies farmer intents and extracts farmer occupation', () {
      const input = 'நான் விவசாயம் பண்றேன், ஏதாவது உதவி இருக்கா?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.farmerSchemes);

      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.isFarmer, isTrue);
      expect(analysis.updatedProfile.occupation, 'farmer');
    });

    test('classifies student scholarship inquiries', () {
      const input = 'என் பொண்ணு காலேஜ் படிக்கிறா, scholarship ஏதாவது கிடைக்குமா?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.scholarshipSearch);

      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.isStudent, isTrue);
      expect(analysis.updatedProfile.occupation, 'student');
      expect(analysis.updatedProfile.gender, 'Female');
    });

    test('classifies unemployed inquiries', () {
      const input = 'நான் வேலை இல்லாம இருக்கேன், ஏதாவது government help கிடைக்குமா?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.employmentSchemes);

      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.occupation, 'unemployed');
      expect(analysis.updatedProfile.employmentStatus, 'Unemployed');
    });

    test('classifies housing schemes inquiry', () {
      const input = 'எனக்கு வீடு கட்ட ஏதாவது அரசு உதவி இருக்கா?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.housingSchemes);
    });

    test('classifies senior citizen schemes and extracts age', () {
      const input = 'எனக்கு 60 வயசு ஆகுது, என்ன திட்டம் இருக்கு?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.seniorCitizenSchemes);

      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.age, 60);
    });

    test('classifies disability schemes', () {
      const input = 'எனக்கு disability இருக்கு, ஏதாவது உதவி கிடைக்குமா?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.disabilitySchemes);

      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.isDifferentlyAbled, isTrue);
    });

    test('classifies entrepreneur schemes', () {
      const input = 'நான் business ஆரம்பிக்கப் போறேன், government loan அல்லது support இருக்கா?';
      final intent = SpokenTamilNormalizer.detectIntent(input);
      expect(intent, SpokenIntent.entrepreneurSchemes);

      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.isEntrepreneur, isTrue);
    });

    test('parses income in lakhs correctly', () {
      const input = 'வருமானம் ஒரு லட்சம்';
      final analysis = SpokenTamilNormalizer.analyzeSpokenInput(
        rawSpeech: input,
        existingProfile: const CitizenProfileModel(),
      );
      expect(analysis.updatedProfile.annualFamilyIncome, 100000);
    });

    test('handles noise and low confidence transcription', () {
      expect(SpokenTamilNormalizer.isLowConfidenceOrNoise(''), isTrue);
      expect(SpokenTamilNormalizer.isLowConfidenceOrNoise('...'), isTrue);
      expect(SpokenTamilNormalizer.isLowConfidenceOrNoise('ah'), isTrue);
      expect(SpokenTamilNormalizer.isLowConfidenceOrNoise('aaaaaa'), isTrue);
      expect(SpokenTamilNormalizer.isLowConfidenceOrNoise('நான் விவசாயம் பண்றேன்'), isFalse);
    });
  });
}
