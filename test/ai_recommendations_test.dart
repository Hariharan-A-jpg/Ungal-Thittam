import 'package:flutter_test/flutter_test.dart';
import 'package:ungal_thittam/models/citizen_profile_model.dart';
import 'package:ungal_thittam/data/schemes_data.dart';
import 'package:ungal_thittam/services/eligibility_engine.dart';
import 'package:ungal_thittam/services/ai_recommendation_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AI Scheme Recommendation & Eligibility Engine Test Cases (Prompt Sec 29)', () {
    final schemes = SchemesData.allSchemes;
    final aiService = AIRecommendationService();

    test('Test Case 1: 21-year-old college student, low family income, Tamil Nadu', () {
      final studentProfile = CitizenProfileModel(
        name: 'Karthik',
        age: 21,
        gender: 'Male',
        state: 'Tamil Nadu',
        district: 'Coimbatore',
        occupation: 'Student',
        isStudent: true,
        annualFamilyIncome: 150000,
        casteCategory: 'BC',
      );

      final result = EligibilityEngine.evaluateAll(
        profile: studentProfile,
        schemes: schemes,
      );

      final eligibleAndPotentially = [
        ...result.eligibleSchemes,
        ...result.potentiallyEligibleSchemes,
      ];
      final schemeNames = eligibleAndPotentially.map((e) => e.scheme.name).toList();

      // Verify student schemes appear
      expect(schemeNames.any((name) => name.contains('Tamil Pudhalvan') || name.contains('Student') || name.contains('Scholarship')), isTrue);

      // Verify Grounded AI recommendations generate personalized explanations
      final aiRecs = aiService.generateGroundedRecommendations(
        profile: studentProfile,
        evaluations: eligibleAndPotentially,
      );
      expect(aiRecs.isNotEmpty, isTrue);
      final topRec = aiRecs.first;
      expect(topRec.personalizedReasonEn.isNotEmpty, isTrue);
      expect(topRec.scheme.applyLink.startsWith('http'), isTrue);
    });

    test('Test Case 2: 45-year-old farmer from Tamil Nadu with agricultural land', () {
      final farmerProfile = CitizenProfileModel(
        name: 'Muthusamy',
        age: 45,
        gender: 'Male',
        state: 'Tamil Nadu',
        district: 'Thanjavur',
        occupation: 'Farmer',
        isFarmer: true,
        landHoldingAcres: 3.5,
        annualFamilyIncome: 180000,
        casteCategory: 'General',
      );

      final result = EligibilityEngine.evaluateAll(
        profile: farmerProfile,
        schemes: schemes,
      );

      final matched = [
        ...result.eligibleSchemes,
        ...result.potentiallyEligibleSchemes,
      ];
      final schemeNames = matched.map((e) => e.scheme.name).toList();

      expect(schemeNames.any((name) => name.contains('KISAN') || name.contains('Solar Powered Pump') || name.contains('Farmer')), isTrue);
    });

    test('Test Case 3: 65-year-old Tamil Nadu resident (Senior Citizen)', () {
      final seniorProfile = CitizenProfileModel(
        name: 'Kuppammal',
        age: 65,
        gender: 'Female',
        state: 'Tamil Nadu',
        district: 'Madurai',
        annualFamilyIncome: 60000,
        casteCategory: 'General',
      );

      final result = EligibilityEngine.evaluateAll(
        profile: seniorProfile,
        schemes: schemes,
      );

      final matched = [
        ...result.eligibleSchemes,
        ...result.potentiallyEligibleSchemes,
      ];
      final schemeNames = matched.map((e) => e.scheme.name).toList();

      expect(schemeNames.any((name) => name.contains('Old Age Pension') || name.contains('Health Insurance') || name.contains('Magalir')), isTrue);
    });

    test('Test Case 4: 25-year-old unemployed graduate youth', () {
      final youthProfile = CitizenProfileModel(
        name: 'Vignesh',
        age: 25,
        gender: 'Male',
        state: 'Tamil Nadu',
        district: 'Salem',
        occupation: 'Unemployed',
        employmentStatus: 'Unemployed',
        educationLevel: 'Undergraduate Degree',
        annualFamilyIncome: 200000,
        casteCategory: 'MBC',
      );

      final result = EligibilityEngine.evaluateAll(
        profile: youthProfile,
        schemes: schemes,
      );

      final matched = [
        ...result.eligibleSchemes,
        ...result.potentiallyEligibleSchemes,
      ];
      final schemeNames = matched.map((e) => e.scheme.name).toList();

      expect(schemeNames.any((name) => name.contains('UYEGP') || name.contains('NEEDS') || name.contains('Skill') || name.contains('Employment')), isTrue);
    });

    test('Test Case 5: Ineligible profile fails criteria gracefully with no fake results', () {
      final nonResidentProfile = CitizenProfileModel(
        name: 'John',
        age: 99,
        gender: 'Male',
        state: 'Karnataka', // Out of state
        district: 'Bengaluru',
        annualFamilyIncome: 50000000, // 5 Crores income
      );

      final result = EligibilityEngine.evaluateAll(
        profile: nonResidentProfile,
        schemes: schemes,
      );

      // Should not recommend restricted TN welfare subsidies
      final eligibleNames = result.eligibleSchemes.map((e) => e.scheme.name).toList();
      expect(eligibleNames.contains('Kalaignar Magalir Urimai Thittam (KMUT)'), isFalse);
      expect(eligibleNames.contains('Tamil Pudhalvan Scheme'), isFalse);
      expect(eligibleNames.contains('Old Age Pension Scheme (OAP)'), isFalse);
    });

    test('AI Conversational Profile Intake parses natural text correctly', () {
      const query = 'I am a 21-year-old college student from Coimbatore and my family income is 1.5 lakh';
      final extracted = aiService.parseConversationalProfile(
        naturalQuery: query,
        existingProfile: const CitizenProfileModel(),
      );

      expect(extracted.updatedProfile.age, equals(21));
      expect(extracted.updatedProfile.district, equals('Coimbatore'));
      expect(extracted.updatedProfile.annualFamilyIncome, equals(150000));
      expect(extracted.updatedProfile.isStudent, isTrue);
      expect(extracted.detectedFields.isNotEmpty, isTrue);
    });
  });
}
