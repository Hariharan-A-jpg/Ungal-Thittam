class UserProfileModel {
  final String uid;
  final String name;
  final String phone;
  final String email;
  final String gender;
  final String district;
  final String occupation;
  final String casteCategory;
  final int age;
  final int annualIncome;
  final bool isProfileComplete;
  final List<String> savedSchemes;
  final DateTime? createdAt;

  const UserProfileModel({
    required this.uid,
    this.name = '',
    this.phone = '',
    this.email = '',
    this.gender = '',
    this.district = '',
    this.occupation = '',
    this.casteCategory = '',
    this.age = 0,
    this.annualIncome = 0,
    this.isProfileComplete = false,
    this.savedSchemes = const [],
    this.createdAt,
  });

  bool get isStudent =>
      occupation.toLowerCase().contains('student') ||
      occupation.toLowerCase().contains('மாணவர்');

  bool get isFarmer =>
      occupation.toLowerCase().contains('farmer') ||
      occupation.toLowerCase().contains('விவசாயி');

  bool get isFemale =>
      gender.toLowerCase().contains('female') ||
      gender.toLowerCase().contains('பெண்');

  bool get isMale =>
      gender.toLowerCase().contains('male') ||
      gender.toLowerCase().contains('ஆண்');

  String get casteCode {
    final c = casteCategory.toUpperCase();
    if (c.contains('SC')) return 'SC';
    if (c.contains('ST')) return 'ST';
    if (c.contains('MBC')) return 'MBC';
    if (c.contains('BC')) return 'BC';
    if (c.contains('OBC')) return 'OBC';
    if (c.contains('MINORITY')) return 'Minority';
    return 'General';
  }

  UserProfileModel copyWith({
    String? uid,
    String? name,
    String? phone,
    String? email,
    String? gender,
    String? district,
    String? occupation,
    String? casteCategory,
    int? age,
    int? annualIncome,
    bool? isProfileComplete,
    List<String>? savedSchemes,
    DateTime? createdAt,
  }) {
    return UserProfileModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      district: district ?? this.district,
      occupation: occupation ?? this.occupation,
      casteCategory: casteCategory ?? this.casteCategory,
      age: age ?? this.age,
      annualIncome: annualIncome ?? this.annualIncome,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      savedSchemes: savedSchemes ?? this.savedSchemes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'phone': phone,
      'email': email,
      'gender': gender,
      'district': district,
      'occupation': occupation,
      'casteCategory': casteCategory,
      'age': age,
      'annualIncome': annualIncome,
      'isProfileComplete': isProfileComplete,
      'savedSchemes': savedSchemes,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      gender: map['gender'] ?? '',
      district: map['district'] ?? '',
      occupation: map['occupation'] ?? '',
      casteCategory: map['casteCategory'] ?? '',
      age: map['age'] ?? 0,
      annualIncome: map['annualIncome'] ?? 0,
      isProfileComplete: map['isProfileComplete'] ?? false,
      savedSchemes: List<String>.from(map['savedSchemes'] ?? []),
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'])
          : null,
    );
  }
}
