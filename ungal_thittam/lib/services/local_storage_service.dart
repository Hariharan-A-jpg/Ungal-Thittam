import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile_model.dart';
import '../models/scheme_model.dart';

class LocalStorageService {
  static const _keyProfile = 'user_profile';
  static const _keyLoggedIn = 'is_logged_in';
  static const _keyEmail = 'user_email';
  static const _keyUsers = 'registered_users'; // Map<email, {password, name}>

  // ── User Registration ─────────────────────────────────────────────────────

  Future<bool> userExists(String email) async {
    final users = await _getUsers();
    return users.containsKey(email.toLowerCase());
  }

  Future<void> registerUser(String email, String password, String name) async {
    final users = await _getUsers();
    users[email.toLowerCase()] = {'password': password, 'name': name};
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsers, jsonEncode(users));
  }

  Future<bool> validateLogin(String email, String password) async {
    final users = await _getUsers();
    final user = users[email.toLowerCase()];
    if (user == null) return false;
    return user['password'] == password;
  }

  Future<String?> getRegisteredName(String email) async {
    final users = await _getUsers();
    return users[email.toLowerCase()]?['name'];
  }

  Future<Map<String, Map<String, String>>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyUsers);
    if (raw == null) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, Map<String, String>.from(v)));
  }

  // ── Session ───────────────────────────────────────────────────────────────

  Future<void> setLoggedIn(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, true);
    await prefs.setString(_keyEmail, email.toLowerCase());
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyEmail);
  }

  // ── Profile ───────────────────────────────────────────────────────────────

  Future<void> saveProfile(UserProfileModel profile) async {
    final prefs = await SharedPreferences.getInstance();
    final email = (profile.email.isNotEmpty ? profile.email : await getEmail())?.toLowerCase();
    final key = (email != null && email.isNotEmpty) ? '${_keyProfile}_$email' : _keyProfile;
    await prefs.setString(key, jsonEncode(profile.toMap()));
  }

  Future<UserProfileModel?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final email = (await getEmail())?.toLowerCase();
    if (email == null) return null;
    final key = '${_keyProfile}_$email';
    final data = prefs.getString(key);
    if (data == null) {
      final legacyData = prefs.getString(_keyProfile);
      if (legacyData != null) {
        return UserProfileModel.fromMap(jsonDecode(legacyData));
      }
      return null;
    }
    return UserProfileModel.fromMap(jsonDecode(data));
  }

  // ── Saved Schemes ─────────────────────────────────────────────────────────

  Future<void> saveSchemes(List<String> schemeIds) async {
    final prefs = await SharedPreferences.getInstance();
    final email = (await getEmail())?.toLowerCase();
    final key = (email != null && email.isNotEmpty) ? 'saved_schemes_$email' : 'saved_schemes';
    await prefs.setStringList(key, schemeIds);
  }

  Future<List<String>> getSavedSchemes() async {
    final prefs = await SharedPreferences.getInstance();
    final email = (await getEmail())?.toLowerCase();
    final key = (email != null && email.isNotEmpty) ? 'saved_schemes_$email' : 'saved_schemes';
    return prefs.getStringList(key) ?? [];
  }

  // ── Custom Schemes Storage ────────────────────────────────────────────────
  static const _keyCustomSchemes = 'custom_synced_schemes';

  Future<void> saveCustomSchemes(List<Map<String, dynamic>> schemesMap) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCustomSchemes, jsonEncode(schemesMap));
  }

  Future<List<SchemeModel>> loadCustomSchemes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyCustomSchemes);
    if (raw == null) return [];
    try {
      final List<dynamic> list = jsonDecode(raw);
      return list.map((item) => SchemeModel.fromMap(Map<String, dynamic>.from(item))).toList();
    } catch (e) {
      return [];
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────────

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, false);
    await prefs.remove(_keyEmail);
  }
}
