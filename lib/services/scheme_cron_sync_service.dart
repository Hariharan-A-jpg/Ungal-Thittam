import 'dart:async';
import 'package:flutter/foundation.dart';
import 'scheme_sync_service.dart';

/// Periodic Background Sync Manager (Cron Job Simulator).
/// Runs daily or weekly scheduled tasks to update government scheme data automatically.
class SchemeCronSyncService {
  static final SchemeCronSyncService _instance = SchemeCronSyncService._internal();
  factory SchemeCronSyncService() => _instance;
  SchemeCronSyncService._internal();

  Timer? _cronTimer;
  final SchemeSyncService _syncService = SchemeSyncService();

  // Default sync interval: Every 24 hours (Daily Cron)
  Duration _syncInterval = const Duration(hours: 24);
  bool _isRunning = false;
  DateTime? _lastCronRunTime;

  bool get isRunning => _isRunning;
  DateTime? get lastCronRunTime => _lastCronRunTime;

  /// Start automated periodic cron job (daily/weekly)
  void startPeriodicCronSync({Duration? interval, Function(int updatedCount)? onSyncComplete}) {
    if (interval != null) {
      _syncInterval = interval;
    }

    _cronTimer?.cancel();
    _isRunning = true;

    debugPrint('Cron Job Initialized: Scheme sync scheduled every ${_syncInterval.inHours} hours.');

    // Execute immediate sync on start
    _runScheduledSync(onSyncComplete);

    // Schedule timer loop
    _cronTimer = Timer.periodic(_syncInterval, (_) {
      _runScheduledSync(onSyncComplete);
    });
  }

  /// Stop cron job
  void stopCronSync() {
    _cronTimer?.cancel();
    _isRunning = false;
    debugPrint('Cron Job Stopped.');
  }

  Future<void> _runScheduledSync(Function(int updatedCount)? onSyncComplete) async {
    try {
      debugPrint('Cron Job Running: Updating scheme data from live government sources...');
      final schemes = await _syncService.executeSync(forceScrape: true);
      _lastCronRunTime = DateTime.now();
      debugPrint('Cron Job Complete: ${schemes.length} active schemes updated.');
      if (onSyncComplete != null) {
        onSyncComplete(schemes.length);
      }
    } catch (e) {
      debugPrint('Cron Job Sync Error: $e');
    }
  }
}
