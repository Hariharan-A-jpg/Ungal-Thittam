import 'package:flutter/material.dart';
import '../models/user_profile_model.dart';
import '../services/local_storage_service.dart';
import '../services/firebase_auth_service.dart';

class ProfileProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();
  final FirebaseAuthService _firebaseAuth = FirebaseAuthService();

  UserProfileModel? _profile;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfileModel? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isProfileComplete => _profile?.isProfileComplete ?? false;

  Future<void> loadProfile() async {
    _setLoading(true);
    try {
      final user = _firebaseAuth.currentUser;
      UserProfileModel? loadedProfile;

      if (user != null && user.uid.isNotEmpty) {
        try {
          loadedProfile = await _firebaseAuth.getProfileFromFirestore(user.uid);
        } catch (_) {}
      }

      loadedProfile ??= await _storage.getProfile();

      _profile = loadedProfile;

      // Restore saved schemes
      if (_profile != null) {
        final saved = await _storage.getSavedSchemes();
        _profile = _profile!.copyWith(savedSchemes: saved);
      }
    } catch (e) {
      _errorMessage = e.toString();
    }
    _setLoading(false);
  }

  Future<bool> saveProfile({
    required String name,
    required int age,
    required String gender,
    required String district,
    required String occupation,
    required int annualIncome,
    required String casteCategory,
  }) async {
    _setLoading(true);
    try {
      final email = await _storage.getEmail();
      final user = _firebaseAuth.currentUser;
      final uid = user?.uid.isNotEmpty == true ? user!.uid : 'local_user';

      final updatedProfile = UserProfileModel(
        uid: uid,
        name: name,
        phone: _profile?.phone ?? '',
        email: email ?? user?.email ?? _profile?.email ?? '',
        gender: gender,
        district: district,
        occupation: occupation,
        casteCategory: casteCategory,
        age: age,
        annualIncome: annualIncome,
        isProfileComplete: true,
        savedSchemes: _profile?.savedSchemes ?? [],
        createdAt: _profile?.createdAt ?? DateTime.now(),
      );

      // Save to local storage
      await _storage.saveProfile(updatedProfile);

      // Sync to Firestore if user is authenticated
      try {
        await _firebaseAuth.saveProfileToFirestore(updatedProfile);
      } catch (_) {}

      _profile = updatedProfile;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<void> toggleSaveScheme(String schemeId) async {
    if (_profile == null) return;

    final saved = List<String>.from(_profile!.savedSchemes);
    if (saved.contains(schemeId)) {
      saved.remove(schemeId);
    } else {
      saved.add(schemeId);
    }
    _profile = _profile!.copyWith(savedSchemes: saved);
    await _storage.saveSchemes(saved);

    // Sync to Firestore
    if (_profile != null) {
      try {
        await _firebaseAuth.saveProfileToFirestore(_profile!);
      } catch (_) {}
    }

    notifyListeners();
  }

  bool isSchemeSelected(String schemeId) {
    return _profile?.savedSchemes.contains(schemeId) ?? false;
  }

  void clearProfile() {
    _profile = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
