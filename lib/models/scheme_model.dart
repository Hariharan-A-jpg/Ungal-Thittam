enum SchemeCategory {
  education,
  farmer,
  women,
  scholarship,
  health,
  employment,
  housing,
  socialSecurity,
  differentlyAbled,
  entrepreneurship,
}

extension SchemeCategoryExtension on SchemeCategory {
  String get displayName {
    switch (this) {
      case SchemeCategory.education:
        return 'Education';
      case SchemeCategory.farmer:
        return 'Farmers';
      case SchemeCategory.women:
        return 'Women & Child';
      case SchemeCategory.scholarship:
        return 'Scholarships';
      case SchemeCategory.health:
        return 'Health';
      case SchemeCategory.employment:
        return 'Employment & Skill';
      case SchemeCategory.housing:
        return 'Housing';
      case SchemeCategory.socialSecurity:
        return 'Social Security';
      case SchemeCategory.differentlyAbled:
        return 'Differently Abled';
      case SchemeCategory.entrepreneurship:
        return 'MSME & Business';
    }
  }

  String get displayNameTamil {
    switch (this) {
      case SchemeCategory.education:
        return 'கல்வி';
      case SchemeCategory.farmer:
        return 'விவசாயிகள்';
      case SchemeCategory.women:
        return 'பெண்கள் மற்றும் குழந்தைகள்';
      case SchemeCategory.scholarship:
        return 'உதவித்தொகை';
      case SchemeCategory.health:
        return 'சுகாதாரம்';
      case SchemeCategory.employment:
        return 'வேலைவாய்ப்பு & திறன்';
      case SchemeCategory.housing:
        return 'வீட்டு வசதி';
      case SchemeCategory.socialSecurity:
        return 'சமூக பாதுகாப்பு';
      case SchemeCategory.differentlyAbled:
        return 'மாற்றுத்திறனாளிகள்';
      case SchemeCategory.entrepreneurship:
        return 'தொழில்முனைவு';
    }
  }

  String get emoji {
    switch (this) {
      case SchemeCategory.education:
        return '🎓';
      case SchemeCategory.farmer:
        return '🚜';
      case SchemeCategory.women:
        return '👩';
      case SchemeCategory.scholarship:
        return '📜';
      case SchemeCategory.health:
        return '🏥';
      case SchemeCategory.employment:
        return '💼';
      case SchemeCategory.housing:
        return '🏠';
      case SchemeCategory.socialSecurity:
        return '🛡️';
      case SchemeCategory.differentlyAbled:
        return '♿';
      case SchemeCategory.entrepreneurship:
        return '🚀';
    }
  }
}

class SchemeModel {
  final String id;
  final String name;
  final String nameTamil;
  final String description;
  final String descriptionTamil;
  final SchemeCategory category;
  final String eligibility;
  final String eligibilityTamil;
  final String benefits;
  final String benefitsTamil;
  final String applyLink;
  final bool isCentral;
  final List<String> tags;

  // Metadata & Transparency
  final String department;
  final String governmentLevel; // 'Tamil Nadu', 'Central'
  final List<String> requiredDocuments;
  final String applicationProcess;
  final String officialSourceUrl;
  final List<String> districtRestriction;
  final List<String> specialConditions;
  final String status; // 'active', 'inactive'

  // For AI & Eligibility Matching
  final String? targetGender; // 'male', 'female', 'any'
  final int? minAge;
  final int? maxAge;
  final int? maxIncome; // Annual income limit
  final List<String>? targetOccupations;
  final List<String>? targetCastes;
  final bool? forStudent;
  final bool? forFarmer;
  final bool? forDifferentlyAbled;

  // Data Availability & Freshness Fields
  final DateTime? lastUpdated;
  final DateTime? expiryDate;
  final String sourceUrl;
  final String verificationStatus; // 'verified', 'pending_review', 'synced_api', 'scraped'
  final String dataOrigin; // 'static_seed', 'tn_gov_api', 'web_scraper', 'admin_panel'

  const SchemeModel({
    required this.id,
    required this.name,
    required this.nameTamil,
    required this.description,
    required this.descriptionTamil,
    required this.category,
    required this.eligibility,
    required this.eligibilityTamil,
    required this.benefits,
    required this.benefitsTamil,
    required this.applyLink,
    required this.isCentral,
    required this.tags,
    this.department = 'Government of Tamil Nadu',
    String? governmentLevel,
    this.requiredDocuments = const [
      'Aadhaar Card',
      'Ration Card / Smart Card',
      'Income Certificate',
      'Bank Account Passbook',
    ],
    this.applicationProcess = 'Apply online via the official government portal or visit your nearest e-Sevai / Taluk office.',
    String? officialSourceUrl,
    this.districtRestriction = const [],
    this.specialConditions = const [],
    this.status = 'active',
    this.targetGender,
    this.minAge,
    this.maxAge,
    this.maxIncome,
    this.targetOccupations,
    this.targetCastes,
    this.forStudent,
    this.forFarmer,
    this.forDifferentlyAbled,
    this.lastUpdated,
    this.expiryDate,
    String? sourceUrl,
    this.verificationStatus = 'verified',
    this.dataOrigin = 'static_seed',
  })  : governmentLevel = governmentLevel ?? (isCentral ? 'Central' : 'Tamil Nadu'),
        officialSourceUrl = officialSourceUrl ?? sourceUrl ?? applyLink,
        sourceUrl = sourceUrl ?? officialSourceUrl ?? applyLink;

  bool get isExpired =>
      expiryDate != null && DateTime.now().isAfter(expiryDate!);

  bool get isOutdated {
    if (lastUpdated == null) return false;
    return DateTime.now().difference(lastUpdated!).inDays > 90;
  }

  /// Convenience alias for applyLink to support standard scholarship URL references
  String get applyUrl => applyLink;

  /// Returns officialSourceUrl if available, otherwise applyLink
  String get officialUrl =>
      officialSourceUrl.isNotEmpty ? officialSourceUrl : applyLink;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'nameTamil': nameTamil,
      'description': description,
      'descriptionTamil': descriptionTamil,
      'category': category.name,
      'eligibility': eligibility,
      'eligibilityTamil': eligibilityTamil,
      'benefits': benefits,
      'benefitsTamil': benefitsTamil,
      'applyLink': applyLink,
      'isCentral': isCentral,
      'tags': tags,
      'department': department,
      'governmentLevel': governmentLevel,
      'requiredDocuments': requiredDocuments,
      'applicationProcess': applicationProcess,
      'officialSourceUrl': officialSourceUrl,
      'districtRestriction': districtRestriction,
      'specialConditions': specialConditions,
      'status': status,
      'targetGender': targetGender,
      'minAge': minAge,
      'maxAge': maxAge,
      'maxIncome': maxIncome,
      'targetOccupations': targetOccupations,
      'targetCastes': targetCastes,
      'forStudent': forStudent,
      'forFarmer': forFarmer,
      'forDifferentlyAbled': forDifferentlyAbled,
      'lastUpdated': lastUpdated?.toIso8601String(),
      'expiryDate': expiryDate?.toIso8601String(),
      'sourceUrl': sourceUrl,
      'verificationStatus': verificationStatus,
      'dataOrigin': dataOrigin,
    };
  }

  factory SchemeModel.fromMap(Map<String, dynamic> map) {
    SchemeCategory cat = SchemeCategory.education;
    for (final c in SchemeCategory.values) {
      if (c.name == map['category']) {
        cat = c;
        break;
      }
    }

    final isCent = map['isCentral'] ?? false;
    return SchemeModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      nameTamil: map['nameTamil'] ?? map['name'] ?? '',
      description: map['description'] ?? '',
      descriptionTamil: map['descriptionTamil'] ?? map['description'] ?? '',
      category: cat,
      eligibility: map['eligibility'] ?? '',
      eligibilityTamil: map['eligibilityTamil'] ?? map['eligibility'] ?? '',
      benefits: map['benefits'] ?? '',
      benefitsTamil: map['benefitsTamil'] ?? map['benefits'] ?? '',
      applyLink: map['applyLink'] ?? 'https://www.tn.gov.in',
      isCentral: isCent,
      tags: List<String>.from(map['tags'] ?? []),
      department: map['department'] ?? (isCent ? 'Government of India' : 'Government of Tamil Nadu'),
      governmentLevel: map['governmentLevel'] ?? (isCent ? 'Central' : 'Tamil Nadu'),
      requiredDocuments: map['requiredDocuments'] != null
          ? List<String>.from(map['requiredDocuments'])
          : const [
              'Aadhaar Card',
              'Ration Card / Smart Card',
              'Income Certificate',
              'Bank Account Passbook',
            ],
      applicationProcess: map['applicationProcess'] ??
          'Apply online via the official government portal or visit your nearest e-Sevai / Taluk office.',
      officialSourceUrl: map['officialSourceUrl'] ?? map['sourceUrl'] ?? map['applyLink'] ?? 'https://www.tn.gov.in',
      districtRestriction: map['districtRestriction'] != null
          ? List<String>.from(map['districtRestriction'])
          : const [],
      specialConditions: map['specialConditions'] != null
          ? List<String>.from(map['specialConditions'])
          : const [],
      status: map['status'] ?? 'active',
      targetGender: map['targetGender'],
      minAge: map['minAge'],
      maxAge: map['maxAge'],
      maxIncome: map['maxIncome'],
      targetOccupations: map['targetOccupations'] != null
          ? List<String>.from(map['targetOccupations'])
          : null,
      targetCastes: map['targetCastes'] != null
          ? List<String>.from(map['targetCastes'])
          : null,
      forStudent: map['forStudent'],
      forFarmer: map['forFarmer'],
      forDifferentlyAbled: map['forDifferentlyAbled'],
      lastUpdated: map['lastUpdated'] != null
          ? DateTime.tryParse(map['lastUpdated'])
          : null,
      expiryDate: map['expiryDate'] != null
          ? DateTime.tryParse(map['expiryDate'])
          : null,
      sourceUrl: map['sourceUrl'] ?? map['applyLink'] ?? 'https://www.tn.gov.in',
      verificationStatus: map['verificationStatus'] ?? 'verified',
      dataOrigin: map['dataOrigin'] ?? 'static_seed',
    );
  }

  SchemeModel copyWith({
    String? id,
    String? name,
    String? nameTamil,
    String? description,
    String? descriptionTamil,
    SchemeCategory? category,
    String? eligibility,
    String? eligibilityTamil,
    String? benefits,
    String? benefitsTamil,
    String? applyLink,
    bool? isCentral,
    List<String>? tags,
    String? department,
    String? governmentLevel,
    List<String>? requiredDocuments,
    String? applicationProcess,
    String? officialSourceUrl,
    List<String>? districtRestriction,
    List<String>? specialConditions,
    String? status,
    String? targetGender,
    int? minAge,
    int? maxAge,
    int? maxIncome,
    List<String>? targetOccupations,
    List<String>? targetCastes,
    bool? forStudent,
    bool? forFarmer,
    bool? forDifferentlyAbled,
    DateTime? lastUpdated,
    DateTime? expiryDate,
    String? sourceUrl,
    String? verificationStatus,
    String? dataOrigin,
  }) {
    return SchemeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      nameTamil: nameTamil ?? this.nameTamil,
      description: description ?? this.description,
      descriptionTamil: descriptionTamil ?? this.descriptionTamil,
      category: category ?? this.category,
      eligibility: eligibility ?? this.eligibility,
      eligibilityTamil: eligibilityTamil ?? this.eligibilityTamil,
      benefits: benefits ?? this.benefits,
      benefitsTamil: benefitsTamil ?? this.benefitsTamil,
      applyLink: applyLink ?? this.applyLink,
      isCentral: isCentral ?? this.isCentral,
      tags: tags ?? this.tags,
      department: department ?? this.department,
      governmentLevel: governmentLevel ?? this.governmentLevel,
      requiredDocuments: requiredDocuments ?? this.requiredDocuments,
      applicationProcess: applicationProcess ?? this.applicationProcess,
      officialSourceUrl: officialSourceUrl ?? this.officialSourceUrl,
      districtRestriction: districtRestriction ?? this.districtRestriction,
      specialConditions: specialConditions ?? this.specialConditions,
      status: status ?? this.status,
      targetGender: targetGender ?? this.targetGender,
      minAge: minAge ?? this.minAge,
      maxAge: maxAge ?? this.maxAge,
      maxIncome: maxIncome ?? this.maxIncome,
      targetOccupations: targetOccupations ?? this.targetOccupations,
      targetCastes: targetCastes ?? this.targetCastes,
      forStudent: forStudent ?? this.forStudent,
      forFarmer: forFarmer ?? this.forFarmer,
      forDifferentlyAbled: forDifferentlyAbled ?? this.forDifferentlyAbled,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      expiryDate: expiryDate ?? this.expiryDate,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      dataOrigin: dataOrigin ?? this.dataOrigin,
    );
  }
}

