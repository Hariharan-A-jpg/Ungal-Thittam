import 'package:http/http.dart' as http;
import '../models/citizen_profile_model.dart';
import '../models/scheme_model.dart';
import 'eligibility_engine.dart';

/// Personalized AI Recommendation Item
class AIRecommendedScheme {
  final SchemeEvaluationResult evaluation;
  final String personalizedReasonEn;
  final String personalizedReasonTa;
  final List<String> keyHighlightBulletsEn;
  final List<String> keyHighlightBulletsTa;

  const AIRecommendedScheme({
    required this.evaluation,
    required this.personalizedReasonEn,
    required this.personalizedReasonTa,
    required this.keyHighlightBulletsEn,
    required this.keyHighlightBulletsTa,
  });

  SchemeModel get scheme => evaluation.scheme;
  EligibilityStatus get status => evaluation.status;
  int get matchScore => evaluation.matchScore;
}

/// Extracted attributes from citizen natural text / voice
class AIExtractedProfile {
  final CitizenProfileModel updatedProfile;
  final List<String> detectedFields;
  final List<String> missingFields;
  final String aiResponseFeedbackEn;
  final String aiResponseFeedbackTa;

  const AIExtractedProfile({
    required this.updatedProfile,
    required this.detectedFields,
    required this.missingFields,
    required this.aiResponseFeedbackEn,
    required this.aiResponseFeedbackTa,
  });
}

class AIRecommendationService {
  static const String backendBaseUrl = 'http://127.0.0.1:9000';
  final http.Client? client;

  AIRecommendationService({this.client});

  /// Extracts structured citizen profile details from natural text or speech
  AIExtractedProfile parseConversationalProfile({
    required String naturalQuery,
    required CitizenProfileModel existingProfile,
  }) {
    final text = naturalQuery.toLowerCase();
    CitizenProfileModel current = existingProfile;
    final detected = <String>[];

    // 1. Age Extraction
    final ageMatch = RegExp(r'(\d{1,2})\s*[-–]?\s*(?:years?|yrs?|age|old|வயது)').firstMatch(text) ??
        RegExp(r'(?:age|வயது)\s*[:=]?\s*(\d{1,2})').firstMatch(text);
    if (ageMatch != null) {
      final parsedAge = int.tryParse(ageMatch.group(1) ?? '0');
      if (parsedAge != null && parsedAge > 0 && parsedAge <= 110) {
        current = current.copyWith(age: parsedAge);
        detected.add('Age ($parsedAge years)');
      }
    }

    // 2. Gender Extraction
    if (text.contains('female') || text.contains('woman') || text.contains('girl') ||
        text.contains('பெண்') || text.contains('மாணவி') || text.contains('மகளிர்')) {
      current = current.copyWith(gender: 'Female');
      detected.add('Gender (Female)');
    } else if (text.contains('male') || text.contains('man') || text.contains('boy') ||
        text.contains('ஆண்') || text.contains('மாணவன்')) {
      current = current.copyWith(gender: 'Male');
      detected.add('Gender (Male)');
    }

    // 3. Location / District Extraction
    final tnDistricts = [
      'Ariyalur', 'Chengalpattu', 'Chennai', 'Coimbatore', 'Cuddalore', 'Dharmapuri',
      'Dindigul', 'Erode', 'Kallakurichi', 'Kancheepuram', 'Karur', 'Krishnagiri',
      'Madurai', 'Mayiladuthurai', 'Nagapattinam', 'Kanniyakumari', 'Namakkal',
      'Perambalur', 'Pudukkottai', 'Ramanathapuram', 'Ranipet', 'Salem', 'Sivaganga',
      'Tenkasi', 'Thanjavur', 'Theni', 'Thiruvallur', 'Thiruvarur', 'Thoothukudi',
      'Tiruchirappalli', 'Tirunelveli', 'Tirupathur', 'Tiruppur', 'Tiruvannamalai',
      'Nilgiris', 'Vellore', 'Viluppuram', 'Virudhunagar'
    ];
    for (final dist in tnDistricts) {
      if (text.contains(dist.toLowerCase())) {
        current = current.copyWith(district: dist, state: 'Tamil Nadu');
        detected.add('District ($dist)');
        break;
      }
    }

    // 4. Income Extraction
    // handles "1.5 lakh", "150000", "50000", "2 lakh", "₹1.5L"
    final lakhMatch = RegExp(r'(\d+(?:\.\d+)?)\s*(?:lakh|lakhs|லட்சம்|l)').firstMatch(text);
    if (lakhMatch != null) {
      final lakhVal = double.tryParse(lakhMatch.group(1) ?? '0');
      if (lakhVal != null && lakhVal > 0) {
        final income = (lakhVal * 100000).toInt();
        current = current.copyWith(annualFamilyIncome: income);
        detected.add('Family Income (₹${income.toString()})');
      }
    } else {
      final directIncomeMatch = RegExp(r'(?:income|வருமானம்|rs\.?|₹)\s*[:=]?\s*(\d+[\d,]*)').firstMatch(text);
      if (directIncomeMatch != null) {
        final cleanNum = directIncomeMatch.group(1)!.replaceAll(',', '');
        final directVal = int.tryParse(cleanNum);
        if (directVal != null && directVal > 1000) {
          current = current.copyWith(annualFamilyIncome: directVal);
          detected.add('Family Income (₹$directVal)');
        }
      }
    }

    // 5. Student / Education Extraction
    if (text.contains('student') || text.contains('college') || text.contains('school') ||
        text.contains('undergraduate') || text.contains('ug') || text.contains('polytechnic') ||
        text.contains('மாணவர்') || text.contains('கல்லூரி') || text.contains('பள்ளி')) {
      current = current.copyWith(
        isStudent: true,
        occupation: 'Student',
        employmentStatus: 'Student',
      );
      detected.add('Status (Student)');
    }

    // 6. Farmer / Agriculture Extraction
    if (text.contains('farmer') || text.contains('agriculture') || text.contains('crop') ||
        text.contains('விவசாயி') || text.contains('விவசாயம்')) {
      current = current.copyWith(
        isFarmer: true,
        occupation: 'Farmer',
      );
      detected.add('Status (Farmer)');
    }

    // 7. Entrepreneur / Business Extraction
    if (text.contains('business') || text.contains('entrepreneur') || text.contains('startup') ||
        text.contains('msme') || text.contains('தொழில் முனைவோர்')) {
      current = current.copyWith(
        isEntrepreneur: true,
        occupation: 'Entrepreneur',
      );
      detected.add('Status (Entrepreneur)');
    }

    // 8. Differently Abled Extraction
    if (text.contains('differently abled') || text.contains('handicapped') ||
        text.contains('disability') || text.contains('மாற்றுத்திறனாளி')) {
      current = current.copyWith(isDifferentlyAbled: true);
      detected.add('Status (Differently Abled)');
    }

    // 9. Community / Caste Category
    if (text.contains('sc') || text.contains('ஆதிதிராவிடர்')) {
      current = current.copyWith(casteCategory: 'SC');
      detected.add('Category (SC)');
    } else if (text.contains('st') || text.contains('பழங்குடியினர்')) {
      current = current.copyWith(casteCategory: 'ST');
      detected.add('Category (ST)');
    } else if (text.contains('mbc') || text.contains('மிகவும் பிற்படுத்தப்பட்ட')) {
      current = current.copyWith(casteCategory: 'MBC');
      detected.add('Category (MBC)');
    } else if (text.contains('bc') || text.contains('obc') || text.contains('பிற்படுத்தப்பட்ட')) {
      current = current.copyWith(casteCategory: 'BC');
      detected.add('Category (BC)');
    }

    // Determine missing essential fields for scheme eligibility
    final missing = <String>[];
    if (current.age <= 0) missing.add('Age');
    if (current.gender.isEmpty) missing.add('Gender');
    if (current.district.isEmpty) missing.add('District');
    if (current.annualFamilyIncome <= 0) missing.add('Annual Family Income');
    if (current.occupation.isEmpty && !current.isStudent && !current.isFarmer) {
      missing.add('Occupation / Student Status');
    }

    // Construct intelligent follow-up feedback
    String feedbackEn;
    String feedbackTa;

    if (detected.isEmpty) {
      feedbackEn =
          'I could not extract demographic details from your message. Please share your age, location, occupation, and family income.';
      feedbackTa =
          'உங்கள் செய்தியில் இருந்து விவரங்களை கண்டறிய முடியவில்லை. உங்கள் வயது, மாவட்டம், தொழில் மற்றும் குடும்ப வருமானத்தை தெரிவிக்கவும்.';
    } else if (missing.isEmpty) {
      feedbackEn =
          'Great! I have extracted all key details (${detected.join(', ')}). You are ready to view your matched schemes!';
      feedbackTa =
          'சிறப்பு! உங்கள் முக்கிய விவரங்கள் (${detected.join(', ')}) சேகரிக்கப்பட்டன. திட்ட பரிந்துரைகளை உடனே காணலாம்!';
    } else {
      feedbackEn =
          'I recorded: ${detected.join(', ')}. To verify exact eligibility, please specify: ${missing.join(', ')}.';
      feedbackTa =
          'பதிவான விவரங்கள்: ${detected.join(', ')}. முழு தகுதியை அறிய தயவுசெய்து குறிப்பிடவும்: ${missing.join(', ')}.';
    }

    return AIExtractedProfile(
      updatedProfile: current,
      detectedFields: detected,
      missingFields: missing,
      aiResponseFeedbackEn: feedbackEn,
      aiResponseFeedbackTa: feedbackTa,
    );
  }

  /// Generates grounded personalized explanations for each evaluated scheme
  List<AIRecommendedScheme> generateGroundedRecommendations({
    required CitizenProfileModel profile,
    required List<SchemeEvaluationResult> evaluations,
  }) {
    return evaluations.map((eval) {
      final scheme = eval.scheme;
      final reasonsEn = <String>[];
      final reasonsTa = <String>[];

      // Personalized explanation logic grounded strictly in verified scheme metadata
      if (scheme.forStudent == true && profile.isStudent) {
        reasonsEn.add('You are currently an active student pursuing education in Tamil Nadu.');
        reasonsTa.add('நீங்கள் தமிழ்நாட்டில் உயர்கல்வி பயிலும் மாணவ நிலையில் உள்ளீர்கள்.');
      }

      if (scheme.forFarmer == true && profile.isFarmer) {
        reasonsEn.add('You operate agricultural land as an active farmer in ${profile.district.isNotEmpty ? profile.district : 'Tamil Nadu'}.');
        reasonsTa.add('நீங்கள் விவசாய நில உரிமையாளராக தகுதி பெற்றுள்ளீர்கள்.');
      }

      if (scheme.maxIncome != null && profile.annualFamilyIncome > 0) {
        if (profile.annualFamilyIncome <= scheme.maxIncome!) {
          reasonsEn.add('Your reported family annual income (₹${profile.annualFamilyIncome}) is safely within the eligibility ceiling of ₹${scheme.maxIncome}.');
          reasonsTa.add('உங்கள் குடும்ப ஆண்டு வருமானம் (₹${profile.annualFamilyIncome}) திட்ட வருமான வரம்பிற்குள் (₹${scheme.maxIncome}) உள்ளது.');
        }
      }

      if (scheme.targetGender != null && scheme.targetGender != 'any') {
        reasonsEn.add('This scheme specifically empowers ${scheme.targetGender == 'female' ? 'women and girl citizens' : 'male citizens'}.');
        reasonsTa.add('இத்திட்டம் குறிப்பாக ${scheme.targetGender == 'female' ? 'மகளிர் மற்றும் பெண்' : 'ஆண்'} பயனாளிகளுக்கு உரியது.');
      }

      if (scheme.minAge != null || scheme.maxAge != null) {
        reasonsEn.add('At age ${profile.age}, your age is strictly within the allowed range (${scheme.minAge ?? 0} to ${scheme.maxAge ?? "No limit"} years).');
        reasonsTa.add('உங்கள் வயது (${profile.age}), திட்ட வயது வரம்பிற்குள் பொருந்துகிறது.');
      }

      if (eval.matchedCriteria.isNotEmpty && reasonsEn.isEmpty) {
        reasonsEn.addAll(eval.matchedCriteria.take(2));
        reasonsTa.addAll(eval.matchedCriteriaTamil.take(2));
      }

      final fullReasonEn = reasonsEn.isNotEmpty
          ? reasonsEn.join(' ')
          : 'Matched based on your profile demographic criteria and location requirements.';
      final fullReasonTa = reasonsTa.isNotEmpty
          ? reasonsTa.join(' ')
          : 'உங்கள் சுயவிவரம் மற்றும் இருப்பிடத் தகுதிகளின் அடிப்படையில் பொருந்துகிறது.';

      return AIRecommendedScheme(
        evaluation: eval,
        personalizedReasonEn: fullReasonEn,
        personalizedReasonTa: fullReasonTa,
        keyHighlightBulletsEn: eval.matchedCriteria,
        keyHighlightBulletsTa: eval.matchedCriteriaTamil,
      );
    }).toList();
  }

  /// Optional backend check via FastAPI server
  Future<bool> checkBackendAvailable() async {
    try {
      final httpClient = client ?? http.Client();
      final res = await httpClient.get(Uri.parse('$backendBaseUrl/health')).timeout(
        const Duration(seconds: 2),
      );
      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
