import '../models/citizen_profile_model.dart';
import '../core/constants/app_dropdown_data.dart';

/// Supported user spoken intents
enum SpokenIntent {
  findSchemes,
  checkEligibility,
  scholarshipSearch,
  farmerSchemes,
  womenSchemes,
  employmentSchemes,
  housingSchemes,
  healthSchemes,
  seniorCitizenSchemes,
  disabilitySchemes,
  entrepreneurSchemes,
  documentsRequired,
  applicationHelp,
  schemeDetails,
  unclearInput,
}

/// Extracted intent and demographic profile data from spoken Tamil/English
class SpokenAnalysisResult {
  final SpokenIntent intent;
  final String normalizedQuery;
  final CitizenProfileModel updatedProfile;
  final bool isUnclearOrNoise;
  final List<String> extractedClues;

  const SpokenAnalysisResult({
    required this.intent,
    required this.normalizedQuery,
    required this.updatedProfile,
    required this.isUnclearOrNoise,
    required this.extractedClues,
  });
}

/// Normalization & Intent Understanding Layer for Rural Tamil Citizens
/// Handles colloquial village Tamil, Tanglish (Tamil+English), incomplete phrases,
/// and low-confidence speech.
class SpokenTamilNormalizer {
  /// Checks if the speech input is too corrupted, empty, or pure noise
  static bool isLowConfidenceOrNoise(String rawText) {
    final t = rawText.trim();
    if (t.isEmpty) return true;
    if (t.length < 2) return true;

    // Meaningless noise / single punctuation symbols
    if (RegExp(r'^[\s\.,!?:;\-_~`\(\)\*]+$').hasMatch(t)) return true;

    // Common filler words without substance
    final fillers = {'uh', 'um', 'ah', 'mm', 'ம்', 'ஆ', 'ஊ'};
    if (fillers.contains(t.toLowerCase())) return true;

    // Repeated single characters like aaaaaa, ......, hhhhhh
    if (RegExp(r'^(.)\1+$').hasMatch(t)) return true;

    return false;
  }

  /// Normalizes spoken Tamil/English text into consistent phrases
  static String normalize(String rawText) {
    String text = rawText.toLowerCase().trim();

    // 1. Colloquial Farmer variations
    text = text.replaceAll(RegExp(r'\b(விவசாயம் பண்றேன்|விவசாயம் பண்ணுறேன்|தோட்டம் வச்சிருக்கேன்|தோட்டம் பாக்குறேன்|farm பண்றேன்)\b'), 'விவசாயி');

    // 2. Colloquial Student / College variations
    text = text.replaceAll(RegExp(r'\b(காலேஜ் படிக்கிறேன்|காலேஜ் படிக்கிறா|காலேஜ் போறேன்|படிக்கிறேன்|படிக்கிறா|படிக்குது|college படிக்கிறேன்)\b'), 'மாணவர்');

    // 3. Colloquial Unemployed variations
    text = text.replaceAll(RegExp(r'\b(வேலை இல்ல|வேலை இல்லாம இருக்கேன்|job இல்ல|வேலை தேடுறேன்)\b'), 'வேலையற்றவர்');

    // 4. Colloquial Housing variations
    text = text.replaceAll(RegExp(r'\b(வீடு கட்ட|வீட்டுக்கு உதவி|கூர வீடு|வீட்டு திட்டம்)\b'), 'வீடு கட்டும் திட்டம்');

    // 5. Colloquial Senior Citizen variations
    text = text.replaceAll(RegExp(r'\b(வயசானவங்களுக்கு|முதியோர் உதவி|பென்ஷன்|வயசு 60|வயசு 65)\b'), 'முதியோர் பென்ஷன்');

    // 6. Colloquial Disability variations
    text = text.replaceAll(RegExp(r'\b(disability இருக்கு|ஊனம்|கை கால் சரியில்ல)\b'), 'மாற்றுத்திறனாளி');

    // 7. Colloquial Entrepreneur / Loan variations
    text = text.replaceAll(RegExp(r'\b(business ஆரம்பிக்க|சுய தொழில் பண்ண|கடை வைக்க|தொழில் கடன்)\b'), 'தொழில் கடன்');

    // 8. Colloquial Low Income expressions
    text = text.replaceAll(RegExp(r'\b(வருமானம் ரொம்ப கம்மி|ரொம்ப ஏழை|பணம் கஷ்டம்)\b'), 'குறைந்த வருமானம்');

    // 9. Spoken currency / lakhs conversion
    text = text.replaceAll('ஒரு லட்சம்', '100000');
    text = text.replaceAll('1 லட்சம்', '100000');
    text = text.replaceAll('1.5 லட்சம்', '150000');
    text = text.replaceAll('இரண்டு லட்சம்', '200000');
    text = text.replaceAll('2 லட்சம்', '200000');
    text = text.replaceAll('2.5 லட்சம்', '250000');

    return text.trim();
  }

  /// Detects the citizen's spoken intent
  static SpokenIntent detectIntent(String text) {
    final t = text.toLowerCase();

    // 1. Documents required
    if (t.contains('document') || t.contains('ஆவணம்') || t.contains('சான்றிதழ்') || t.contains('என்ன வேணும்')) {
      return SpokenIntent.documentsRequired;
    }

    // 2. Application help
    if (t.contains('apply') || t.contains('விண்ணப்பிக்க') || t.contains('எப்படி பதிவு') || t.contains('எப்படி விண்ணப்ப')) {
      return SpokenIntent.applicationHelp;
    }

    // 3. Check Eligibility
    if (t.contains('eligible') || t.contains('தகுதி இருக்கா') || t.contains('எனக்கு கிடைக்குமா') || t.contains('தகுதியானவரா')) {
      return SpokenIntent.checkEligibility;
    }

    // 4. Scholarship / Student Education
    if (t.contains('scholarship') || t.contains('ஸ்காலர்ஷிப்') || t.contains('மாணவ') || t.contains('கல்வி') ||
        t.contains('college') || t.contains('கல்லூரி') || t.contains('படிப்பு')) {
      return SpokenIntent.scholarshipSearch;
    }

    // 5. Farmer / Agriculture
    if (t.contains('விவசாய') || t.contains('farmer') || t.contains('பயிர்') || t.contains('நிலம்') ||
        t.contains('விதை') || t.contains('பம்ப்') || t.contains('tractor') || t.contains('டிராக்டர்')) {
      return SpokenIntent.farmerSchemes;
    }

    // 6. Women Schemes
    if (t.contains('பெண்') || t.contains('மகளிர்') || t.contains('women') || t.contains('உரிமைத் தொகை') ||
        t.contains('மாதம் 1000') || t.contains('விதவை') || t.contains('தாய்')) {
      return SpokenIntent.womenSchemes;
    }

    // 7. Housing Schemes
    if (t.contains('வீடு') || t.contains('house') || t.contains('housing') || t.contains('கனவு இல்லம்') ||
        t.contains('குடிசை') || t.contains('கட்டுமான')) {
      return SpokenIntent.housingSchemes;
    }

    // 8. Health / Medical
    if (t.contains('மருத்துவ') || t.contains('காப்பீடு') || t.contains('health') || t.contains('insurance') ||
        t.contains('ஆஸ்பத்திரி') || t.contains('காப்பீட்டு')) {
      return SpokenIntent.healthSchemes;
    }

    // 9. Senior Citizen / Pension
    if (t.contains('முதியோர்') || t.contains('பென்ஷன்') || t.contains('senior') || t.contains('oap') ||
        t.contains('60 வயசு') || t.contains('65 வயசு')) {
      return SpokenIntent.seniorCitizenSchemes;
    }

    // 10. Disability
    if (t.contains('மாற்றுத்திறனாளி') || t.contains('disability') || t.contains('ஊனம்')) {
      return SpokenIntent.disabilitySchemes;
    }

    // 11. Entrepreneur / Business Loan
    if (t.contains('தொழில்') || t.contains('loan') || t.contains('கடன்') || t.contains('business') ||
        t.contains('needs') || t.contains('uyegp') || t.contains('சுய தொழில்')) {
      return SpokenIntent.entrepreneurSchemes;
    }

    // 12. Employment / Job
    if (t.contains('வேலை') || t.contains('job') || t.contains('வேலையற்ற') || t.contains('employment')) {
      return SpokenIntent.employmentSchemes;
    }

    return SpokenIntent.findSchemes;
  }

  /// Full spoken analysis: normalizes text, validates confidence, and extracts demographic clues
  static SpokenAnalysisResult analyzeSpokenInput({
    required String rawSpeech,
    required CitizenProfileModel existingProfile,
  }) {
    if (isLowConfidenceOrNoise(rawSpeech)) {
      return SpokenAnalysisResult(
        intent: SpokenIntent.unclearInput,
        normalizedQuery: rawSpeech,
        updatedProfile: existingProfile,
        isUnclearOrNoise: true,
        extractedClues: const [],
      );
    }

    final normalized = normalize(rawSpeech);
    final intent = detectIntent(normalized);
    final clues = <String>[];
    CitizenProfileModel current = existingProfile;

    // 1. Extract Age
    final ageMatch = RegExp(r'(\d{1,2})\s*[-–]?\s*(?:years?|yrs?|age|old|வயது|வயசு)').firstMatch(normalized) ??
        RegExp(r'(?:age|வயது|வயசு)\s*[:=]?\s*(\d{1,2})').firstMatch(normalized);
    if (ageMatch != null) {
      final parsedAge = int.tryParse(ageMatch.group(1) ?? '0');
      if (parsedAge != null && parsedAge > 0 && parsedAge <= 110) {
        current = current.copyWith(age: parsedAge);
        clues.add('Age: $parsedAge');
      }
    }

    // 2. Extract Gender
    if (normalized.contains('female') ||
        normalized.contains('பெண்') ||
        normalized.contains('பொண்ணு') ||
        normalized.contains('பொம்பள') ||
        normalized.contains('மகள்') ||
        normalized.contains('daughter')) {
      current = current.copyWith(gender: 'Female');
      clues.add('Gender: Female');
    } else if (normalized.contains('male') ||
        normalized.contains('ஆண்') ||
        normalized.contains('பையன்') ||
        normalized.contains('ஆம்பள') ||
        normalized.contains('மகன்') ||
        normalized.contains('son')) {
      current = current.copyWith(gender: 'Male');
      clues.add('Gender: Male');
    }

    // 3. Extract Occupation / Status
    if (intent == SpokenIntent.scholarshipSearch || normalized.contains('மாணவ') || normalized.contains('student')) {
      current = current.copyWith(
        occupation: 'student',
        isStudent: true,
        educationLevel: current.educationLevel.isNotEmpty ? current.educationLevel : 'ug',
      );
      clues.add('Status: Student');
    } else if (intent == SpokenIntent.farmerSchemes || normalized.contains('விவசாய') || normalized.contains('farmer')) {
      current = current.copyWith(
        occupation: 'farmer',
        isFarmer: true,
      );
      clues.add('Status: Farmer');
    } else if (intent == SpokenIntent.entrepreneurSchemes || normalized.contains('தொழில்') || normalized.contains('business')) {
      current = current.copyWith(
        occupation: 'entrepreneur',
        isEntrepreneur: true,
      );
      clues.add('Status: Entrepreneur');
    } else if (intent == SpokenIntent.employmentSchemes || normalized.contains('வேலையற்ற') || normalized.contains('unemployed')) {
      current = current.copyWith(
        occupation: 'unemployed',
        employmentStatus: 'Unemployed',
      );
      clues.add('Status: Unemployed');
    }

    // 4. Extract Disability
    if (intent == SpokenIntent.disabilitySchemes || normalized.contains('மாற்றுத்திறனாளி') || normalized.contains('disability')) {
      current = current.copyWith(
        isDifferentlyAbled: true,
        disabilityPercentage: current.disabilityPercentage > 0 ? current.disabilityPercentage : 40,
      );
      clues.add('Condition: Differently Abled');
    }

    // 5. Extract Senior Citizen
    if (intent == SpokenIntent.seniorCitizenSchemes) {
      if (current.age < 60) {
        current = current.copyWith(age: 60);
        clues.add('Age: Senior Citizen (60+)');
      }
    }

    // 6. Extract District from known Tamil Nadu districts
    for (final d in AppDropdownData.districts) {
      final val = d['value']!.toLowerCase();
      final lbl = d['label']!.toLowerCase();
      if (normalized.contains(val) || normalized.contains(lbl)) {
        current = current.copyWith(district: d['value']!);
        clues.add('District: ${d['value']}');
        break;
      }
    }

    // 7. Extract Income
    final lakhMatch = RegExp(r'(\d+(?:\.\d+)?)\s*(?:lakh|lakhs|லட்சம்)').firstMatch(normalized);
    if (lakhMatch != null) {
      final amount = double.tryParse(lakhMatch.group(1) ?? '0');
      if (amount != null && amount > 0) {
        final income = (amount * 100000).toInt();
        current = current.copyWith(annualFamilyIncome: income);
        clues.add('Family Income: ₹$income');
      }
    } else {
      final numIncomeMatch = RegExp(r'(?:income|வருமானம்)\s*[:=]?\s*(?:rs|inr|₹)?\s*(\d{4,7})').firstMatch(normalized);
      if (numIncomeMatch != null) {
        final income = int.tryParse(numIncomeMatch.group(1) ?? '0');
        if (income != null && income > 0) {
          current = current.copyWith(annualFamilyIncome: income);
          clues.add('Family Income: ₹$income');
        }
      }
    }

    return SpokenAnalysisResult(
      intent: intent,
      normalizedQuery: normalized,
      updatedProfile: current,
      isUnclearOrNoise: false,
      extractedClues: clues,
    );
  }
}
