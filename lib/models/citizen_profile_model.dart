import 'user_profile_model.dart';

/// Comprehensive Citizen Profile Model for "Find Schemes For Me"
/// Captures multi-dimensional citizen attributes required by Tamil Nadu & Central welfare schemes.
class CitizenProfileModel {
  // ── 1. Personal Information ──
  final String name;
  final int age;
  final String gender; // 'male', 'female', 'other'
  final String maritalStatus; // 'single', 'married', 'widowed', 'deserted', 'divorced'
  final bool isDifferentlyAbled;
  final int disabilityPercentage; // 0 - 100
  final String casteCategory; // 'SC', 'ST', 'MBC', 'BC', 'OBC', 'Minority', 'General'

  // ── 2. Location Information ──
  final String state; // Default 'Tamil Nadu'
  final String district; // 38 TN Districts
  final String taluk;
  final String villageOrArea;
  final String areaType; // 'Rural', 'Urban'

  // ── 3. Family & Household ──
  final int familySize;
  final int numberOfChildren;
  final int numberOfDependents;
  final int annualFamilyIncome;
  final String rationCardType; // 'PHH', 'PHH-AAY', 'NPHH', 'NPHH-S', 'None'

  // ── 4. Education ──
  final String educationLevel; // 'None', 'Schooling', '10th Passed', '12th Passed', 'Diploma', 'Undergraduate', 'Postgraduate', 'Doctorate'
  final String currentCourse;
  final bool isStudent;
  final String institutionType; // 'Government', 'Government-Aided', 'Private'
  final bool isHosteller; // Day scholar vs Hosteller

  // ── 5. Employment & Occupation ──
  final String employmentStatus; // 'Employed', 'Self-Employed', 'Unemployed', 'Student', 'Retired'
  final String occupation; // e.g. 'Farmer', 'Construction Worker', 'Student', 'Fisherman', 'Weaver', 'Street Vendor', 'IT Professional'
  final String employmentSector; // 'Government', 'Private', 'Organized', 'Unorganized / Daily Wage', 'Self-Employed'

  // ── 6. Conditional: Agriculture / Farmer ──
  final bool isFarmer;
  final double landHoldingAcres; // 0 if none
  final String farmerCategory; // 'Marginal (<2.5 acres)', 'Small (2.5-5 acres)', 'Large (>5 acres)', 'Tenant / Agricultural Labourer'

  // ── 7. Conditional: Entrepreneurship / Business ──
  final bool isEntrepreneur;
  final String businessType;
  final bool hasMsmeRegistration;
  final bool needsBusinessLoan;

  // ── 8. Conditional: Special Profiles ──
  final bool isWelfareBoardMember; // e.g. TN Construction Workers or Fishermen Welfare Board
  final String welfareBoardName;
  final bool isDestituteWidow;
  final bool isFirstGenerationGraduate;

  const CitizenProfileModel({
    this.name = '',
    this.age = 0,
    this.gender = '',
    this.maritalStatus = 'single',
    this.isDifferentlyAbled = false,
    this.disabilityPercentage = 0,
    this.casteCategory = 'General',
    this.state = 'Tamil Nadu',
    this.district = '',
    this.taluk = '',
    this.villageOrArea = '',
    this.areaType = 'Rural',
    this.familySize = 1,
    this.numberOfChildren = 0,
    this.numberOfDependents = 0,
    this.annualFamilyIncome = 0,
    this.rationCardType = 'NPHH',
    this.educationLevel = '',
    this.currentCourse = '',
    this.isStudent = false,
    this.institutionType = 'Government',
    this.isHosteller = false,
    this.employmentStatus = '',
    this.occupation = '',
    this.employmentSector = '',
    this.isFarmer = false,
    this.landHoldingAcres = 0.0,
    this.farmerCategory = '',
    this.isEntrepreneur = false,
    this.businessType = '',
    this.hasMsmeRegistration = false,
    this.needsBusinessLoan = false,
    this.isWelfareBoardMember = false,
    this.welfareBoardName = '',
    this.isDestituteWidow = false,
    this.isFirstGenerationGraduate = false,
  });

  bool get isSeniorCitizen => age >= 60;
  bool get isFemale => gender.toLowerCase() == 'female' || gender == 'பெண்';
  bool get isMale => gender.toLowerCase() == 'male' || gender == 'ஆண்';

  String get normalizedCaste {
    final c = casteCategory.toUpperCase();
    if (c.contains('SC')) return 'SC';
    if (c.contains('ST')) return 'ST';
    if (c.contains('MBC')) return 'MBC';
    if (c.contains('BC')) return 'BC';
    if (c.contains('OBC')) return 'OBC';
    if (c.contains('MINORITY')) return 'Minority';
    return 'General';
  }

  /// Converts to standard UserProfileModel for existing app compatibility
  UserProfileModel toUserProfileModel({String uid = ''}) {
    return UserProfileModel(
      uid: uid,
      name: name,
      gender: gender,
      district: district,
      occupation: occupation.isNotEmpty ? occupation : (isStudent ? 'Student' : (isFarmer ? 'Farmer' : '')),
      casteCategory: casteCategory,
      age: age,
      annualIncome: annualFamilyIncome,
      isProfileComplete: age > 0 && district.isNotEmpty,
    );
  }

  /// Initializes from an existing UserProfileModel
  factory CitizenProfileModel.fromUserProfile(UserProfileModel user) {
    return CitizenProfileModel(
      name: user.name,
      age: user.age,
      gender: user.gender,
      district: user.district,
      occupation: user.occupation,
      casteCategory: user.casteCategory.isNotEmpty ? user.casteCategory : 'General',
      annualFamilyIncome: user.annualIncome,
      isStudent: user.isStudent,
      isFarmer: user.isFarmer,
    );
  }

  CitizenProfileModel copyWith({
    String? name,
    int? age,
    String? gender,
    String? maritalStatus,
    bool? isDifferentlyAbled,
    int? disabilityPercentage,
    String? casteCategory,
    String? state,
    String? district,
    String? taluk,
    String? villageOrArea,
    String? areaType,
    int? familySize,
    int? numberOfChildren,
    int? numberOfDependents,
    int? annualFamilyIncome,
    String? rationCardType,
    String? educationLevel,
    String? currentCourse,
    bool? isStudent,
    String? institutionType,
    bool? isHosteller,
    String? employmentStatus,
    String? occupation,
    String? employmentSector,
    bool? isFarmer,
    double? landHoldingAcres,
    String? farmerCategory,
    bool? isEntrepreneur,
    String? businessType,
    bool? hasMsmeRegistration,
    bool? needsBusinessLoan,
    bool? isWelfareBoardMember,
    String? welfareBoardName,
    bool? isDestituteWidow,
    bool? isFirstGenerationGraduate,
  }) {
    return CitizenProfileModel(
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      isDifferentlyAbled: isDifferentlyAbled ?? this.isDifferentlyAbled,
      disabilityPercentage: disabilityPercentage ?? this.disabilityPercentage,
      casteCategory: casteCategory ?? this.casteCategory,
      state: state ?? this.state,
      district: district ?? this.district,
      taluk: taluk ?? this.taluk,
      villageOrArea: villageOrArea ?? this.villageOrArea,
      areaType: areaType ?? this.areaType,
      familySize: familySize ?? this.familySize,
      numberOfChildren: numberOfChildren ?? this.numberOfChildren,
      numberOfDependents: numberOfDependents ?? this.numberOfDependents,
      annualFamilyIncome: annualFamilyIncome ?? this.annualFamilyIncome,
      rationCardType: rationCardType ?? this.rationCardType,
      educationLevel: educationLevel ?? this.educationLevel,
      currentCourse: currentCourse ?? this.currentCourse,
      isStudent: isStudent ?? this.isStudent,
      institutionType: institutionType ?? this.institutionType,
      isHosteller: isHosteller ?? this.isHosteller,
      employmentStatus: employmentStatus ?? this.employmentStatus,
      occupation: occupation ?? this.occupation,
      employmentSector: employmentSector ?? this.employmentSector,
      isFarmer: isFarmer ?? this.isFarmer,
      landHoldingAcres: landHoldingAcres ?? this.landHoldingAcres,
      farmerCategory: farmerCategory ?? this.farmerCategory,
      isEntrepreneur: isEntrepreneur ?? this.isEntrepreneur,
      businessType: businessType ?? this.businessType,
      hasMsmeRegistration: hasMsmeRegistration ?? this.hasMsmeRegistration,
      needsBusinessLoan: needsBusinessLoan ?? this.needsBusinessLoan,
      isWelfareBoardMember: isWelfareBoardMember ?? this.isWelfareBoardMember,
      welfareBoardName: welfareBoardName ?? this.welfareBoardName,
      isDestituteWidow: isDestituteWidow ?? this.isDestituteWidow,
      isFirstGenerationGraduate: isFirstGenerationGraduate ?? this.isFirstGenerationGraduate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'maritalStatus': maritalStatus,
      'isDifferentlyAbled': isDifferentlyAbled,
      'disabilityPercentage': disabilityPercentage,
      'casteCategory': casteCategory,
      'state': state,
      'district': district,
      'taluk': taluk,
      'villageOrArea': villageOrArea,
      'areaType': areaType,
      'familySize': familySize,
      'numberOfChildren': numberOfChildren,
      'numberOfDependents': numberOfDependents,
      'annualFamilyIncome': annualFamilyIncome,
      'rationCardType': rationCardType,
      'educationLevel': educationLevel,
      'currentCourse': currentCourse,
      'isStudent': isStudent,
      'institutionType': institutionType,
      'isHosteller': isHosteller,
      'employmentStatus': employmentStatus,
      'occupation': occupation,
      'employmentSector': employmentSector,
      'isFarmer': isFarmer,
      'landHoldingAcres': landHoldingAcres,
      'farmerCategory': farmerCategory,
      'isEntrepreneur': isEntrepreneur,
      'businessType': businessType,
      'hasMsmeRegistration': hasMsmeRegistration,
      'needsBusinessLoan': needsBusinessLoan,
      'isWelfareBoardMember': isWelfareBoardMember,
      'welfareBoardName': welfareBoardName,
      'isDestituteWidow': isDestituteWidow,
      'isFirstGenerationGraduate': isFirstGenerationGraduate,
    };
  }

  factory CitizenProfileModel.fromMap(Map<String, dynamic> map) {
    return CitizenProfileModel(
      name: map['name'] ?? '',
      age: map['age'] ?? 0,
      gender: map['gender'] ?? '',
      maritalStatus: map['maritalStatus'] ?? 'single',
      isDifferentlyAbled: map['isDifferentlyAbled'] ?? false,
      disabilityPercentage: map['disabilityPercentage'] ?? 0,
      casteCategory: map['casteCategory'] ?? 'General',
      state: map['state'] ?? 'Tamil Nadu',
      district: map['district'] ?? '',
      taluk: map['taluk'] ?? '',
      villageOrArea: map['villageOrArea'] ?? '',
      areaType: map['areaType'] ?? 'Rural',
      familySize: map['familySize'] ?? 1,
      numberOfChildren: map['numberOfChildren'] ?? 0,
      numberOfDependents: map['numberOfDependents'] ?? 0,
      annualFamilyIncome: map['annualFamilyIncome'] ?? 0,
      rationCardType: map['rationCardType'] ?? 'NPHH',
      educationLevel: map['educationLevel'] ?? '',
      currentCourse: map['currentCourse'] ?? '',
      isStudent: map['isStudent'] ?? false,
      institutionType: map['institutionType'] ?? 'Government',
      isHosteller: map['isHosteller'] ?? false,
      employmentStatus: map['employmentStatus'] ?? '',
      occupation: map['occupation'] ?? '',
      employmentSector: map['employmentSector'] ?? '',
      isFarmer: map['isFarmer'] ?? false,
      landHoldingAcres: (map['landHoldingAcres'] ?? 0.0).toDouble(),
      farmerCategory: map['farmerCategory'] ?? '',
      isEntrepreneur: map['isEntrepreneur'] ?? false,
      businessType: map['businessType'] ?? '',
      hasMsmeRegistration: map['hasMsmeRegistration'] ?? false,
      needsBusinessLoan: map['needsBusinessLoan'] ?? false,
      isWelfareBoardMember: map['isWelfareBoardMember'] ?? false,
      welfareBoardName: map['welfareBoardName'] ?? '',
      isDestituteWidow: map['isDestituteWidow'] ?? false,
      isFirstGenerationGraduate: map['isFirstGenerationGraduate'] ?? false,
    );
  }
}
