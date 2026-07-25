import 'package:flutter/material.dart';
import '../models/scheme_model.dart';
import '../models/user_profile_model.dart';
import '../services/recommendation_service.dart';
import '../services/scheme_sync_service.dart';
import '../services/scheme_cron_sync_service.dart';
import '../data/schemes_data.dart';

class SchemeProvider extends ChangeNotifier {
  final RecommendationService _recommendationService = RecommendationService();
  final SchemeSyncService _syncService = SchemeSyncService();
  final SchemeCronSyncService _cronSyncService = SchemeCronSyncService();

  List<SchemeModel> _allSchemes = SchemesData.allSchemes;
  List<SchemeModel> _recommendedSchemes = SchemesData.allSchemes.take(6).toList();
  List<SchemeModel> _filteredSchemes = SchemesData.allSchemes;
  SchemeCategory? _selectedCategory;
  String _searchQuery = '';
  bool _isSyncing = false;
  DateTime? _lastSyncTime;

  List<SchemeModel> get allSchemes => _allSchemes;
  List<SchemeModel> get recommendedSchemes => _recommendedSchemes;
  List<SchemeModel> get filteredSchemes => _filteredSchemes;
  SchemeCategory? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isSyncing => _isSyncing;
  DateTime? get lastSyncTime => _lastSyncTime ?? _syncService.lastSyncTime;

  SchemeProvider() {
    _initPeriodicSync();
  }

  /// Initialize periodic background cron sync for scheme freshness
  void _initPeriodicSync() {
    _cronSyncService.startPeriodicCronSync(
      interval: const Duration(hours: 24),
      onSyncComplete: (updatedCount) {
        triggerLiveSync(forceScrape: false);
      },
    );
  }

  Future<void> triggerLiveSync({bool forceScrape = false}) async {
    _isSyncing = true;
    notifyListeners();

    try {
      final freshSchemes = await _syncService.executeSync(forceScrape: forceScrape);
      if (freshSchemes.isNotEmpty) {
        _allSchemes = freshSchemes;
      }
      _lastSyncTime = DateTime.now();
    } catch (e) {
      debugPrint('Sync failed: $e');
    } finally {
      _isSyncing = false;
      _applyFilters();
      notifyListeners();
    }
  }

  void loadSchemes(UserProfileModel? profile) {
    if (profile != null && profile.isProfileComplete) {
      _recommendedSchemes = _recommendationService.getRecommendedSchemes(profile);
    } else {
      // Enforce strict directive: DO NOT recommend general or popular schemes when profile data is missing
      _recommendedSchemes = [];
    }

    _applyFilters();
    notifyListeners();
  }

  void addCustomScheme(SchemeModel newScheme) {
    _allSchemes.insert(0, newScheme);
    _applyFilters();
    notifyListeners();
  }

  void verifyScheme(String schemeId) {
    final idx = _allSchemes.indexWhere((s) => s.id == schemeId);
    if (idx != -1) {
      _allSchemes[idx] = _allSchemes[idx].copyWith(
        verificationStatus: 'verified',
        lastUpdated: DateTime.now(),
      );
      _applyFilters();
      notifyListeners();
    }
  }

  void markSchemeExpired(String schemeId) {
    final idx = _allSchemes.indexWhere((s) => s.id == schemeId);
    if (idx != -1) {
      _allSchemes[idx] = _allSchemes[idx].copyWith(
        expiryDate: DateTime.now().subtract(const Duration(days: 1)),
      );
      _applyFilters();
      notifyListeners();
    }
  }

  void setCategory(SchemeCategory? category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    // Filter out expired schemes automatically
    var schemes = _allSchemes.where((s) => !s.isExpired).toList();

    if (_selectedCategory != null) {
      schemes = schemes.where((s) => s.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      schemes = schemes
          .where((s) =>
              s.name.toLowerCase().contains(q) ||
              s.nameTamil.contains(q) ||
              s.description.toLowerCase().contains(q) ||
              s.tags.any((t) => t.toLowerCase().contains(q)))
          .toList();
    }

    _filteredSchemes = schemes;
  }

  List<SchemeModel> getSchemesByCategory(SchemeCategory category) {
    return _recommendationService.getSchemesByCategory(category);
  }

  int getCountByCategory(SchemeCategory category) {
    return _allSchemes.where((s) => s.category == category && !s.isExpired).length;
  }

  void clearFilters() {
    _selectedCategory = null;
    _searchQuery = '';
    _applyFilters();
    notifyListeners();
  }

  @override
  void dispose() {
    _cronSyncService.stopCronSync();
    super.dispose();
  }
}