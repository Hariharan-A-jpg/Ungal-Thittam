import '../models/citizen_profile_model.dart';
import '../models/scheme_model.dart';

enum EligibilityStatus {
  eligible,
  potentiallyEligible,
  notEligible,
}

extension EligibilityStatusExtension on EligibilityStatus {
  String get label {
    switch (this) {
      case EligibilityStatus.eligible:
        return 'Eligible';
      case EligibilityStatus.potentiallyEligible:
        return 'Potentially Eligible';
      case EligibilityStatus.notEligible:
        return 'Not Eligible';
    }
  }

  String get labelTamil {
    switch (this) {
      case EligibilityStatus.eligible:
        return 'தகுதியுடையவர்';
      case EligibilityStatus.potentiallyEligible:
        return 'வாய்ப்புள்ள தகுதி';
      case EligibilityStatus.notEligible:
        return 'தகுதியற்றவர்';
    }
  }
}

/// Evaluation result for a single scheme against a citizen profile
class SchemeEvaluationResult {
  final SchemeModel scheme;
  final EligibilityStatus status;
  final List<String> matchedCriteria;
  final List<String> matchedCriteriaTamil;
  final List<String> pendingVerifications;
  final List<String> pendingVerificationsTamil;
  final List<String> disqualifications;
  final int matchScore; // 0 to 100

  const SchemeEvaluationResult({
    required this.scheme,
    required this.status,
    required this.matchedCriteria,
    required this.matchedCriteriaTamil,
    this.pendingVerifications = const [],
    this.pendingVerificationsTamil = const [],
    this.disqualifications = const [],
    required this.matchScore,
  });

  bool get isEligible => status == EligibilityStatus.eligible;
  bool get isPotentiallyEligible => status == EligibilityStatus.potentiallyEligible;
}

/// Overall eligibility evaluation response
class EligibilityEngineResult {
  final List<SchemeEvaluationResult> eligibleSchemes;
  final List<SchemeEvaluationResult> potentiallyEligibleSchemes;
  final List<SchemeEvaluationResult> otherSchemes;
  final List<String> missingInfoFields;
  final String disclaimer;
  final String disclaimerTamil;

  const EligibilityEngineResult({
    required this.eligibleSchemes,
    required this.potentiallyEligibleSchemes,
    required this.otherSchemes,
    required this.missingInfoFields,
    this.disclaimer =
        'You appear eligible based on the information provided. Final eligibility is subject to government authority verification and document submission.',
    this.disclaimerTamil =
        'நீங்கள் வழங்கிய தகவல்களின் அடிப்படையில் தகுதியுடையவராகத் தெரிகிறீர்கள். இறுதி தகுதி அரசு அலுவலர் சரிபார்ப்பு மற்றும் ஆவண சமர்ப்பிப்புக்கு உட்பட்டது.',
  });

  int get totalMatched => eligibleSchemes.length + potentiallyEligibleSchemes.length;
}

class EligibilityEngine {
  /// Evaluates all available schemes against the citizen's profile
  static EligibilityEngineResult evaluateAll({
    required CitizenProfileModel profile,
    required List<SchemeModel> schemes,
  }) {
    final eligibleList = <SchemeEvaluationResult>[];
    final potentiallyEligibleList = <SchemeEvaluationResult>[];
    final otherList = <SchemeEvaluationResult>[];
    final missingFields = <String>{};

    for (final scheme in schemes) {
      if (scheme.isExpired || scheme.status.toLowerCase() == 'inactive') {
        continue;
      }

      final result = evaluateScheme(profile, scheme);

      if (result.status == EligibilityStatus.eligible) {
        eligibleList.add(result);
      } else if (result.status == EligibilityStatus.potentiallyEligible) {
        potentiallyEligibleList.add(result);
      } else {
        otherList.add(result);
      }

      // Check if profile has missing fields that could impact evaluation
      if (scheme.targetGender != null && profile.gender.isEmpty) {
        missingFields.add('gender');
      }
      if ((scheme.minAge != null || scheme.maxAge != null) && profile.age == 0) {
        missingFields.add('age');
      }
      if (scheme.maxIncome != null && profile.annualFamilyIncome == 0) {
        missingFields.add('annual_income');
      }
    }

    // Sort by highest match score
    eligibleList.sort((a, b) => b.matchScore.compareTo(a.matchScore));
    potentiallyEligibleList.sort((a, b) => b.matchScore.compareTo(a.matchScore));

    return EligibilityEngineResult(
      eligibleSchemes: eligibleList,
      potentiallyEligibleSchemes: potentiallyEligibleList,
      otherSchemes: otherList,
      missingInfoFields: missingFields.toList(),
    );
  }

  /// Evaluates a single scheme using structured rule matching
  static SchemeEvaluationResult evaluateScheme(CitizenProfileModel profile, SchemeModel scheme) {
    final matched = <String>[];
    final matchedTa = <String>[];
    final pending = <String>[];
    final pendingTa = <String>[];
    final disqualified = <String>[];

    int score = 40; // Base presence in repository

    // 0. Official Link Guard
    if (scheme.applyLink.isEmpty || !scheme.applyLink.toLowerCase().startsWith('http')) {
      disqualified.add('Official application portal unavailable.');
      return SchemeEvaluationResult(
        scheme: scheme,
        status: EligibilityStatus.notEligible,
        matchedCriteria: matched,
        matchedCriteriaTamil: matchedTa,
        disqualifications: disqualified,
        matchScore: 0,
      );
    }

    // 1. State / District Restriction
    final isTnState = profile.state.toLowerCase().contains('tamil nadu') ||
        profile.state.toLowerCase().contains('tn');
    if (!scheme.isCentral && !isTnState && profile.state.isNotEmpty) {
      disqualified.add('Scheme is restricted to residents of Tamil Nadu.');
    } else {
      matched.add('Resident criteria satisfied (${profile.state.isNotEmpty ? profile.state : 'Tamil Nadu'})');
      matchedTa.add('குடியிருப்பு தகுதி பொருந்துகிறது (தமிழ்நாடு)');
    }

    if (scheme.districtRestriction.isNotEmpty && profile.district.isNotEmpty) {
      final inDistrict = scheme.districtRestriction.any(
        (d) => d.toLowerCase() == profile.district.toLowerCase(),
      );
      if (!inDistrict) {
        disqualified.add('Restricted to specific districts: ${scheme.districtRestriction.join(', ')}');
      } else {
        matched.add('District Eligible (${profile.district})');
        matchedTa.add('மாவட்டம் தகுதியுடையது (${profile.district})');
        score += 10;
      }
    }

    // 2. Gender Restriction
    if (scheme.targetGender != null && scheme.targetGender != 'any') {
      final target = scheme.targetGender!.toLowerCase();
      if (profile.gender.isEmpty) {
        pending.add('Gender verification required (${scheme.targetGender})');
        pendingTa.add('பாலினம் சரிபார்ப்பு தேவை (${scheme.targetGender})');
      } else {
        if (target == 'female' && !profile.isFemale) {
          disqualified.add('Scheme is exclusively for women / female applicants.');
        } else if (target == 'male' && !profile.isMale) {
          disqualified.add('Scheme is exclusively for male applicants.');
        } else {
          matched.add('Gender Eligible (${profile.gender})');
          matchedTa.add('பாலினம் தகுதியுடையது (${profile.gender})');
          score += 15;
        }
      }
    }

    // 3. Age Restrictions
    if (scheme.minAge != null || scheme.maxAge != null) {
      if (profile.age <= 0) {
        pending.add('Age verification required (${scheme.minAge ?? 0} to ${scheme.maxAge ?? "∞"} yrs)');
        pendingTa.add('வயது சரிபார்ப்பு தேவை');
      } else {
        if (scheme.minAge != null && profile.age < scheme.minAge!) {
          disqualified.add('Age is below minimum requirement of ${scheme.minAge} years (Your age: ${profile.age})');
        } else if (scheme.maxAge != null && profile.age > scheme.maxAge!) {
          disqualified.add('Age exceeds maximum limit of ${scheme.maxAge} years (Your age: ${profile.age})');
        } else {
          matched.add('Age Eligible: ${profile.age} years (Requirement: ${scheme.minAge ?? 0} - ${scheme.maxAge ?? "No limit"} yrs)');
          matchedTa.add('வயது தகுதியுடையது: ${profile.age} ஆண்டுகள்');
          score += 15;
        }
      }
    }

    // 4. Annual Income Restrictions
    if (scheme.maxIncome != null && scheme.maxIncome! > 0) {
      if (profile.annualFamilyIncome <= 0) {
        pending.add('Income verification required (Limit: ₹${scheme.maxIncome})');
        pendingTa.add('வருமானம் சரிபார்ப்பு தேவை (வரம்பு: ₹${scheme.maxIncome})');
      } else if (profile.annualFamilyIncome > scheme.maxIncome!) {
        disqualified.add('Annual family income (₹${profile.annualFamilyIncome}) exceeds scheme limit of ₹${scheme.maxIncome}');
      } else {
        matched.add('Income Eligible: ₹${profile.annualFamilyIncome}/yr (Within limit of ₹${scheme.maxIncome})');
        matchedTa.add('வருமானம் தகுதியுடையது: ₹${profile.annualFamilyIncome}/ஆண்டு (வரம்பு: ₹${scheme.maxIncome})');
        score += 15;
      }
    }

    // 5. Student Status
    if (scheme.forStudent == true) {
      if (profile.isStudent) {
        matched.add('Student Status: Enrolled in higher education / school');
        matchedTa.add('மாணவர் தகுதி: கல்வி பயில்பவர்');
        score += 20;
      } else if (profile.occupation.toLowerCase().contains('student')) {
        matched.add('Student Status: Verified via occupation');
        matchedTa.add('மாணவர் தகுதி: சரிபார்க்கப்பட்டது');
        score += 20;
      } else {
        disqualified.add('Scheme is only applicable to actively enrolled students.');
      }
    }

    // 6. Farmer Status
    if (scheme.forFarmer == true) {
      if (profile.isFarmer) {
        matched.add('Farmer Status: Landholder / Agricultural operator');
        matchedTa.add('விவசாயி தகுதி: விவசாய நில உரிமையாளர்');
        score += 20;
      } else if (profile.occupation.toLowerCase().contains('farmer') ||
                 profile.occupation.toLowerCase().contains('விவசாய')) {
        matched.add('Farmer Status: Agricultural occupation verified');
        matchedTa.add('விவசாயி தொழில் தகுதியுடையது');
        score += 20;
      } else {
        disqualified.add('Scheme requires active farmer / agricultural status.');
      }
    }

    // 7. Differently Abled Status
    if (scheme.forDifferentlyAbled == true) {
      if (profile.isDifferentlyAbled) {
        matched.add('Differently Abled status satisfied (${profile.disabilityPercentage}% certified)');
        matchedTa.add('மாற்றுத்திறனாளி தகுதி பொருந்துகிறது');
        score += 25;
      } else {
        disqualified.add('Scheme is exclusively for differently abled individuals.');
      }
    }

    // 8. Social Category / Caste
    if (scheme.targetCastes != null && scheme.targetCastes!.isNotEmpty) {
      final userCaste = profile.normalizedCaste.toUpperCase();
      final targets = scheme.targetCastes!.map((c) => c.toUpperCase()).toList();

      if (targets.contains('ALL') || targets.contains('GENERAL')) {
        matched.add('Social category open to all community groups ($userCaste)');
        matchedTa.add('அனைத்து சமூக பிரிவினருக்கும் பொருந்தும் ($userCaste)');
      } else if (targets.contains(userCaste)) {
        matched.add('Social Category Eligible: $userCaste Community');
        matchedTa.add('சமூகப் பிரிவு தகுதியுடையது: $userCaste');
        score += 15;
      } else if (profile.casteCategory.isEmpty) {
        pending.add('Community certificate required for ${scheme.targetCastes!.join(', ')}');
        pendingTa.add('சாதிச் சான்றிதழ் சரிபார்ப்பு தேவை');
      } else {
        disqualified.add('Scheme is earmarked for ${scheme.targetCastes!.join(', ')} communities (Reported: $userCaste)');
      }
    }

    // 9. Target Occupations
    if (scheme.targetOccupations != null && scheme.targetOccupations!.isNotEmpty) {
      final userOcc = profile.occupation.toLowerCase();
      final hasOcc = scheme.targetOccupations!.any((o) => userOcc.contains(o.toLowerCase()));

      if (hasOcc) {
        matched.add('Occupation Eligible: ${profile.occupation}');
        matchedTa.add('தொழில் தகுதியுடையது: ${profile.occupation}');
        score += 15;
      } else if (profile.occupation.isEmpty) {
        pending.add('Occupation verification required (${scheme.targetOccupations!.join(', ')})');
        pendingTa.add('தொழில் சரிபார்ப்பு தேவை');
      } else {
        disqualified.add('Applicable only to: ${scheme.targetOccupations!.join(', ')}');
      }
    }

    // Determine Final Status
    EligibilityStatus status;
    if (disqualified.isNotEmpty) {
      status = EligibilityStatus.notEligible;
      score = 0;
    } else if (pending.isNotEmpty) {
      status = EligibilityStatus.potentiallyEligible;
      score = (score * 0.8).round().clamp(40, 85);
    } else {
      status = EligibilityStatus.eligible;
      score = score.clamp(80, 100);
    }

    return SchemeEvaluationResult(
      scheme: scheme,
      status: status,
      matchedCriteria: matched,
      matchedCriteriaTamil: matchedTa,
      pendingVerifications: pending,
      pendingVerificationsTamil: pendingTa,
      disqualifications: disqualified,
      matchScore: score,
    );
  }
}
