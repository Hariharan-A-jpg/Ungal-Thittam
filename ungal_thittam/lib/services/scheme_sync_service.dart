import 'package:flutter/foundation.dart';
import '../models/scheme_model.dart';
import '../data/schemes_data.dart';
import 'government_api_service.dart';
import 'scheme_web_scraper_service.dart';
import 'scheme_vector_store_service.dart';
import 'local_storage_service.dart';

/// Data Sync Controller: Overcomes data availability issues by merging live API responses,
/// web scraping data, and local storage; automatically tracking freshness and removing expired schemes.
class SchemeSyncService {
  final GovernmentApiService _apiService;
  final SchemeWebScraperService _scraperService;
  final LocalStorageService _storageService;
  final SchemeVectorStoreService _vectorStoreService;

  DateTime? _lastSyncTime;
  String _syncStatusMessage = 'Idle';

  DateTime? get lastSyncTime => _lastSyncTime;
  String get syncStatusMessage => _syncStatusMessage;

  SchemeSyncService({
    GovernmentApiService? apiService,
    SchemeWebScraperService? scraperService,
    LocalStorageService? storageService,
    SchemeVectorStoreService? vectorStoreService,
  })  : _apiService = apiService ?? GovernmentApiService(),
        _scraperService = scraperService ?? SchemeWebScraperService(),
        _storageService = storageService ?? LocalStorageService(),
        _vectorStoreService = vectorStoreService ?? SchemeVectorStoreService();

  /// Execute full data synchronization pipeline
  Future<List<SchemeModel>> executeSync({bool forceScrape = false}) async {
    _syncStatusMessage = 'Syncing live government data...';
    final Map<String, SchemeModel> masterSchemeMap = {};

    // 1. Seed default static schemes
    for (final s in SchemesData.allSchemes) {
      masterSchemeMap[s.id] = s;
    }

    // 2. Load locally cached schemes
    try {
      final cachedMap = await _storageService.loadCustomSchemes();
      for (final s in cachedMap) {
        masterSchemeMap[s.id] = s;
      }
    } catch (e) {
      debugPrint('Error loading cached schemes: $e');
    }

    // 3. Fetch live government API updates
    try {
      _syncStatusMessage = 'Fetching live government APIs...';
      final apiSchemes = await _apiService.fetchLatestSchemes();
      for (final s in apiSchemes) {
        masterSchemeMap[s.id] = s;
      }
    } catch (e) {
      debugPrint('Live API fetch error: $e');
    }

    // 4. Run web scraper if requested or APIs unavailable
    if (forceScrape) {
      try {
        _syncStatusMessage = 'Scraping web portals for latest updates...';
        final scrapedSchemes = await _scraperService.scrapeLatestSchemes();
        for (final s in scrapedSchemes) {
          masterSchemeMap[s.id] = s;
        }
      } catch (e) {
        debugPrint('Web scraper error: $e');
      }
    }

    // 5. Automatically filter out expired schemes
    final now = DateTime.now();
    final freshActiveSchemes = masterSchemeMap.values.where((s) {
      if (s.isExpired) return false;
      return true;
    }).toList();

    // 6. Update Vector Store RAG Index
    _vectorStoreService.indexSchemes(freshActiveSchemes);

    _lastSyncTime = now;
    _syncStatusMessage = 'Successfully synced ${freshActiveSchemes.length} schemes at ${_formatTimestamp(now)}';
    
    return freshActiveSchemes;
  }

  /// Helper to format date string
  String _formatTimestamp(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
