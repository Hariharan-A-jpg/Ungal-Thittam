import 'package:flutter/material.dart';

/// Centralized Dropdown Architecture for Ungal Thittam
/// Enforces unique internal values, separate bilingual display labels,
/// dynamic deduplication, defensive validation, and legacy data normalization.
class AppDropdownData {
  // ── 1. Occupations ──
  static const List<Map<String, String>> occupations = [
    {'value': 'student', 'label': 'Student / மாணவர்'},
    {'value': 'farmer', 'label': 'Farmer / விவசாயி'},
    {'value': 'agri_labourer', 'label': 'Agricultural Labourer / விவசாயக் கூலி'},
    {'value': 'construction', 'label': 'Construction Worker / கட்டுமானத் தொழிலாளி'},
    {'value': 'weaver', 'label': 'Weaver / நெசவாளர்'},
    {'value': 'fisherman', 'label': 'Fisherman / மீனவர்'},
    {'value': 'entrepreneur', 'label': 'Self-Employed / Business / சுய தொழில்'},
    {'value': 'private_employee', 'label': 'Private Employee / தனியார் ஊழியர்'},
    {'value': 'govt_employee', 'label': 'Government Employee / அரசு ஊழியர்'},
    {'value': 'homemaker', 'label': 'Homemaker / இல்லத்தரசி'},
    {'value': 'unemployed', 'label': 'Unemployed / வேலையற்றவர்'},
    {'value': 'other', 'label': 'Other / மற்றவர்கள்'},
  ];

  // ── 2. Genders ──
  static const List<Map<String, String>> genders = [
    {'value': 'Male', 'label': 'Male / ஆண்'},
    {'value': 'Female', 'label': 'Female / பெண்'},
    {'value': 'Other', 'label': 'Other / மற்றவர்கள்'},
  ];

  // ── 3. Caste / Social Categories ──
  static const List<Map<String, String>> casteCategories = [
    {'value': 'BC', 'label': 'BC / பிற்படுத்தப்பட்டோர்'},
    {'value': 'MBC', 'label': 'MBC / மிகவும் பிற்படுத்தப்பட்டோர்'},
    {'value': 'SC', 'label': 'SC / ஆதிதிராவிடர்'},
    {'value': 'ST', 'label': 'ST / பழங்குடியினர்'},
    {'value': 'OBC', 'label': 'OBC / இதர பிற்படுத்தப்பட்டோர்'},
    {'value': 'Minority', 'label': 'Minority / சிறுபான்மையினர்'},
    {'value': 'General', 'label': 'General / பொதுப்பிரிவு'},
  ];

  // ── 4. Tamil Nadu 38 Districts ──
  static const List<Map<String, String>> districts = [
    {'value': 'Ariyalur', 'label': 'Ariyalur / அரியலூர்'},
    {'value': 'Chengalpattu', 'label': 'Chengalpattu / செங்கல்பட்டு'},
    {'value': 'Chennai', 'label': 'Chennai / சென்னை'},
    {'value': 'Coimbatore', 'label': 'Coimbatore / கோயம்புத்தூர்'},
    {'value': 'Cuddalore', 'label': 'Cuddalore / கடலூர்'},
    {'value': 'Dharmapuri', 'label': 'Dharmapuri / தருமபுரி'},
    {'value': 'Dindigul', 'label': 'Dindigul / திண்டுக்கல்'},
    {'value': 'Erode', 'label': 'Erode / ஈரோடு'},
    {'value': 'Kallakurichi', 'label': 'Kallakurichi / கள்ளக்குறிச்சி'},
    {'value': 'Kancheepuram', 'label': 'Kancheepuram / காஞ்சிபுரம்'},
    {'value': 'Kanniyakumari', 'label': 'Kanniyakumari / கன்னியாகுமரி'},
    {'value': 'Karur', 'label': 'Karur / கரூர்'},
    {'value': 'Krishnagiri', 'label': 'Krishnagiri / கிருஷ்ணகிரி'},
    {'value': 'Madurai', 'label': 'Madurai / மதுரை'},
    {'value': 'Mayiladuthurai', 'label': 'Mayiladuthurai / மயிலாடுதுறை'},
    {'value': 'Nagapattinam', 'label': 'Nagapattinam / நாகப்பட்டினம்'},
    {'value': 'Namakkal', 'label': 'Namakkal / நாமக்கல்'},
    {'value': 'Nilgiris', 'label': 'Nilgiris / நீலகிரி'},
    {'value': 'Perambalur', 'label': 'Perambalur / பெரம்பலூர்'},
    {'value': 'Pudukkottai', 'label': 'Pudukkottai / புதுக்கோட்டை'},
    {'value': 'Ramanathapuram', 'label': 'Ramanathapuram / இராமநாதபுரம்'},
    {'value': 'Ranipet', 'label': 'Ranipet / ராணிப்பேட்டை'},
    {'value': 'Salem', 'label': 'Salem / சேலம்'},
    {'value': 'Sivaganga', 'label': 'Sivaganga / சிவகங்கை'},
    {'value': 'Tenkasi', 'label': 'Tenkasi / தென்காசி'},
    {'value': 'Thanjavur', 'label': 'Thanjavur / தஞ்சாவூர்'},
    {'value': 'Theni', 'label': 'Theni / தேனி'},
    {'value': 'Thoothukudi', 'label': 'Thoothukudi / தூத்துக்குடி'},
    {'value': 'Tiruchirappalli', 'label': 'Tiruchirappalli / திருச்சிராப்பள்ளி'},
    {'value': 'Tirunelveli', 'label': 'Tirunelveli / திருநெல்வேலி'},
    {'value': 'Tirupathur', 'label': 'Tirupathur / திருப்பத்தூர்'},
    {'value': 'Tiruppur', 'label': 'Tiruppur / திருப்பூர்'},
    {'value': 'Tiruvallur', 'label': 'Tiruvallur / திருவள்ளூர்'},
    {'value': 'Tiruvannamalai', 'label': 'Tiruvannamalai / திருவண்ணாமலை'},
    {'value': 'Tiruvarur', 'label': 'Tiruvarur / திருவாரூர்'},
    {'value': 'Vellore', 'label': 'Vellore / வேலூர்'},
    {'value': 'Viluppuram', 'label': 'Viluppuram / விழுப்புரம்'},
    {'value': 'Virudhunagar', 'label': 'Virudhunagar / விருதுநகர்'},
  ];

  // ── 5. Education Levels ──
  static const List<Map<String, String>> educationLevels = [
    {'value': 'none', 'label': 'None / Illiterate / கல்வியறிவற்றவர்'},
    {'value': 'primary', 'label': 'Primary School / தொடக்கக் கல்வி'},
    {'value': '10th', 'label': '10th Standard / 10-ஆம் வகுப்பு'},
    {'value': '12th', 'label': '12th Standard / 12-ஆம் வகுப்பு'},
    {'value': 'diploma', 'label': 'ITI / Diploma / தொழிற்கல்வி'},
    {'value': 'ug', 'label': 'Undergraduate Degree / இளங்கலைப் பட்டம்'},
    {'value': 'pg', 'label': 'Postgraduate Degree / முதுகலைப் பட்டம்'},
  ];

  // ── 6. Employment Sectors ──
  static const List<Map<String, String>> employmentSectors = [
    {'value': 'government', 'label': 'Government / அரசுப் பணி'},
    {'value': 'private', 'label': 'Private / தனியார் துறை'},
    {'value': 'self_employed', 'label': 'Self-Employed / சுய தொழில்'},
    {'value': 'unorganized', 'label': 'Unorganized / Daily Wage / கூலித் தொழில்'},
  ];

  // ── 7. Ration Card Categories ──
  static const List<Map<String, String>> rationCardTypes = [
    {'value': 'PHH', 'label': 'PHH (Priority Household - அரிசி அட்டை)'},
    {'value': 'PHH-AAY', 'label': 'PHH-AAY (Antyodaya Anna Yojana - ஏழையர்)'},
    {'value': 'NPHH', 'label': 'NPHH (Non-Priority Household - அரிசி அட்டை)'},
    {'value': 'NPHH-S', 'label': 'NPHH-S (Sugar Card - சர்க்கரை அட்டை)'},
    {'value': 'None', 'label': 'No Ration Card / குடும்ப அட்டை இல்லை'},
  ];

  // ── 8. Farmer Categories ──
  static const List<Map<String, String>> farmerCategories = [
    {'value': 'marginal', 'label': 'Marginal (< 2.5 acres / குறு விவசாயி)'},
    {'value': 'small', 'label': 'Small (2.5 - 5 acres / சிறு விவசாயி)'},
    {'value': 'large', 'label': 'Large (> 5 acres / பெரிய விவசாயி)'},
    {'value': 'labourer', 'label': 'Agricultural Labourer / Tenant / நிலமற்ற விவசாயி'},
  ];

  // ── 9. Marital Statuses ──
  static const List<Map<String, String>> maritalStatuses = [
    {'value': 'single', 'label': 'Single / திருமணமாகாதவர்'},
    {'value': 'married', 'label': 'Married / திருமணமானவர்'},
    {'value': 'widowed', 'label': 'Widowed / கணவனை இழந்தவர் (விதவை)'},
    {'value': 'deserted', 'label': 'Deserted / கணவரால் கைவிடப்பட்டவர்'},
    {'value': 'divorced', 'label': 'Divorced / விவாகரத்து பெற்றவர்'},
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // DEDUPLICATION & SAFE DROPDOWN ITEM BUILDER
  // ─────────────────────────────────────────────────────────────────────────
  static List<DropdownMenuItem<String>> buildSafeDropdownItems(
    List<Map<String, String>> sourceList, {
    TextStyle? style,
  }) {
    final seen = <String>{};
    final items = <DropdownMenuItem<String>>[];

    for (final item in sourceList) {
      final val = item['value'];
      final lbl = item['label'] ?? val ?? '';
      if (val != null && val.isNotEmpty && !seen.contains(val)) {
        seen.add(val);
        items.add(
          DropdownMenuItem<String>(
            value: val,
            child: Text(
              lbl,
              style: style,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      }
    }

    return items;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // DEFENSIVE VALUE SANITIZER (Prevents DropdownButton assertion crashes)
  // ─────────────────────────────────────────────────────────────────────────
  static String? sanitizeValue(
    String? currentValue,
    List<Map<String, String>> sourceList, {
    String? Function(String?)? normalizer,
  }) {
    if (currentValue == null || currentValue.trim().isEmpty) {
      return null;
    }

    final validValues = sourceList
        .map((e) => e['value'])
        .whereType<String>()
        .toSet();

    // 1. Direct exact match
    if (validValues.contains(currentValue)) {
      return currentValue;
    }

    // 2. Normalization check for legacy strings
    if (normalizer != null) {
      final normalized = normalizer(currentValue);
      if (normalized != null && validValues.contains(normalized)) {
        return normalized;
      }
    }

    // 3. Fallback: match by label or partial string
    final lower = currentValue.toLowerCase().trim();
    for (final item in sourceList) {
      final v = item['value']!;
      final l = (item['label'] ?? '').toLowerCase();
      if (l == lower || l.contains(lower) || lower.contains(v.toLowerCase())) {
        return v;
      }
    }

    // 4. Return null safely to guarantee Flutter assertion NEVER fails
    return null;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // NORMALIZATION LAYER FOR EXISTING / FIREBASE SAVED DATA
  // ─────────────────────────────────────────────────────────────────────────
  static String normalizeOccupation(String? input) {
    if (input == null || input.trim().isEmpty) return 'student';
    final s = input.toLowerCase().trim();

    if (s.contains('student') || s.contains('மாணவ')) return 'student';
    if (s.contains('agri') && s.contains('labour') || s.contains('விவசாயக் கூலி')) {
      return 'agri_labourer';
    }
    if (s.contains('farmer') || s.contains('விவசாய')) return 'farmer';
    if (s.contains('construct') || s.contains('கட்டுமான')) return 'construction';
    if (s.contains('weav') || s.contains('நெசவ')) return 'weaver';
    if (s.contains('fish') || s.contains('மீன')) return 'fisherman';
    if (s.contains('entrepreneur') || s.contains('self') || s.contains('business') || s.contains('சுய')) {
      return 'entrepreneur';
    }
    if (s.contains('govt') || s.contains('government') || s.contains('அரசு')) {
      return 'govt_employee';
    }
    if (s.contains('privat') || s.contains('தனியார்')) return 'private_employee';
    if (s.contains('home') || s.contains('இல்லத்தரசி')) return 'homemaker';
    if (s.contains('unemploy') || s.contains('வேலையற்ற') || s.contains('வேலை இல்லா')) {
      return 'unemployed';
    }
    if (s.contains('other') || s.contains('மற்ற')) return 'other';

    // If it's already one of our values
    for (final o in occupations) {
      if (o['value'] == input) return input;
    }

    return 'other';
  }

  static String normalizeGender(String? input) {
    if (input == null || input.trim().isEmpty) return 'Male';
    final s = input.toLowerCase().trim();
    if (s.contains('female') || s.contains('பெண்') || s.contains('woman') || s.contains('girl')) {
      return 'Female';
    }
    if (s.contains('other') || s.contains('மற்ற')) {
      return 'Other';
    }
    return 'Male';
  }

  static String normalizeCaste(String? input) {
    if (input == null || input.trim().isEmpty) return 'BC';
    final s = input.toUpperCase().trim();
    if (s.contains('MBC')) return 'MBC';
    if (s.contains('SC')) return 'SC';
    if (s.contains('ST')) return 'ST';
    if (s.contains('OBC')) return 'OBC';
    if (s.contains('BC')) return 'BC';
    if (s.contains('MINORITY') || s.contains('சிறுபான்மை')) return 'Minority';
    if (s.contains('GEN') || s.contains('பொது')) return 'General';
    return 'BC';
  }

  static String? normalizeDistrict(String? input) {
    if (input == null || input.trim().isEmpty) return 'Chennai';
    final s = input.toLowerCase().trim();

    for (final d in districts) {
      final val = d['value']!;
      final lbl = d['label']!.toLowerCase();
      if (val.toLowerCase() == s || lbl.contains(s) || s.contains(val.toLowerCase())) {
        return val;
      }
    }
    // Handle specific spelling differences
    if (s.contains('thiruvallur') || s.contains('tiruvallur')) return 'Tiruvallur';
    if (s.contains('thiruvarur') || s.contains('tiruvarur')) return 'Tiruvarur';
    if (s.contains('tirupathur') || s.contains('tirupattur')) return 'Tirupathur';
    if (s.contains('kanyakumari') || s.contains('kanniyakumari')) return 'Kanniyakumari';

    return 'Chennai';
  }

  static String normalizeEducation(String? input) {
    if (input == null || input.trim().isEmpty) return '12th';
    final s = input.toLowerCase().trim();
    if (s.contains('none') || s.contains('illiterate') || s.contains('கல்வியறிவ')) return 'none';
    if (s.contains('primary') || s.contains('தொடக்க')) return 'primary';
    if (s.contains('10') || s.contains('sslc')) return '10th';
    if (s.contains('12') || s.contains('hsc') || s.contains('higher secondary')) return '12th';
    if (s.contains('diploma') || s.contains('iti') || s.contains('பட்டய')) return 'diploma';
    if (s.contains('pg') || s.contains('post') || s.contains('master') || s.contains('முதுகலை')) {
      return 'pg';
    }
    if (s.contains('ug') || s.contains('undergraduate') || s.contains('degree') || s.contains('bachelor') || s.contains('இளங்கலை')) {
      return 'ug';
    }
    return '12th';
  }

  static String normalizeEmploymentSector(String? input) {
    if (input == null || input.trim().isEmpty) return 'private';
    final s = input.toLowerCase().trim();
    if (s.contains('govt') || s.contains('government') || s.contains('அரசு')) return 'government';
    if (s.contains('self') || s.contains('சுய')) return 'self_employed';
    if (s.contains('unorganized') || s.contains('daily') || s.contains('கூலி')) return 'unorganized';
    return 'private';
  }

  static String normalizeRationCard(String? input) {
    if (input == null || input.trim().isEmpty) return 'PHH';
    final s = input.toUpperCase().trim();
    if (s.contains('AAY')) return 'PHH-AAY';
    if (s.contains('NPHH-S') || s.contains('SUGAR') || s.contains('சர்க்கரை')) return 'NPHH-S';
    if (s.contains('NPHH')) return 'NPHH';
    if (s.contains('PHH')) return 'PHH';
    if (s.contains('NONE') || s.contains('இல்லை')) return 'None';
    return 'PHH';
  }

  static String normalizeFarmerCategory(String? input) {
    if (input == null || input.trim().isEmpty) return 'small';
    final s = input.toLowerCase().trim();
    if (s.contains('marginal') || s.contains('<2.5') || s.contains('குறு')) return 'marginal';
    if (s.contains('large') || s.contains('>5') || s.contains('பெரிய')) return 'large';
    if (s.contains('labour') || s.contains('tenant') || s.contains('நிலமற்ற')) return 'labourer';
    return 'small';
  }

  static String normalizeMaritalStatus(String? input) {
    if (input == null || input.trim().isEmpty) return 'single';
    final s = input.toLowerCase().trim();
    if (s.contains('widow') || s.contains('விதவை')) return 'widowed';
    if (s.contains('desert') || s.contains('கைவிடப்பட்ட')) return 'deserted';
    if (s.contains('divorce') || s.contains('விவாகரத்து')) return 'divorced';
    if (s.contains('marri') || s.contains('திருமணமான')) return 'married';
    return 'single';
  }

  /// Helper to get bilingual display label for a stored internal value
  static String getOccupationLabel(String? value) {
    final norm = normalizeOccupation(value);
    final match = occupations.firstWhere((e) => e['value'] == norm, orElse: () => occupations.first);
    return match['label']!;
  }

  static String getCasteLabel(String? value) {
    final norm = normalizeCaste(value);
    final match = casteCategories.firstWhere((e) => e['value'] == norm, orElse: () => casteCategories.first);
    return match['label']!;
  }

  static String getDistrictLabel(String? value) {
    final norm = normalizeDistrict(value);
    final match = districts.firstWhere((e) => e['value'] == norm, orElse: () => districts.first);
    return match['label']!;
  }
}
