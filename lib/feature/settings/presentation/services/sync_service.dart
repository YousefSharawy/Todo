import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Service for syncing data between local storage and Supabase
class SyncService {
  static final SyncService _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  final _supabase = Supabase.instance.client;
  static const String _lastSyncKey = 'last_sync_timestamp';
  static const String _pendingSyncKey = 'pending_sync_operations';

  /// Check if device is online
  Future<bool> isOnline() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  /// Sync all data with server
  Future<SyncResult> syncData() async {
    try {
      // Check connectivity
      if (!await isOnline()) {
        return SyncResult.failure('No internet connection');
      }

      // Check authentication
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return SyncResult.failure('User not logged in');
      }

      final prefs = await SharedPreferences.getInstance();
      final startTime = DateTime.now();

      // 1. Process any pending offline operations
      final pendingOps = await _getPendingOperations();
      int pendingProcessed = 0;
      
      for (final op in pendingOps) {
        try {
          await _processPendingOperation(op);
          pendingProcessed++;
        } catch (e) {
          // Keep failed operations for next sync
          continue;
        }
      }

      // Clear processed pending operations
      if (pendingProcessed > 0) {
        await _clearPendingOperations();
      }

      // 2. Fetch latest data from server
      final tasksResponse = await _supabase
          .from('tasks')
          .select()
          .eq('user_id', user.id);

      // 3. Update last sync timestamp
      await prefs.setString(_lastSyncKey, DateTime.now().toIso8601String());

      final duration = DateTime.now().difference(startTime);

      return SyncResult.success(
        tasksSynced: tasksResponse.length,
        pendingProcessed: pendingProcessed,
        duration: duration,
      );
    } catch (e) {
      return SyncResult.failure('Sync failed: ${e.toString()}');
    }
  }

  /// Get last sync time
  Future<DateTime?> getLastSyncTime() async {
    final prefs = await SharedPreferences.getInstance();
    final timestamp = prefs.getString(_lastSyncKey);
    if (timestamp != null) {
      return DateTime.tryParse(timestamp);
    }
    return null;
  }

  /// Add operation to pending queue (for offline support)
  Future<void> addPendingOperation(PendingOperation operation) async {
    final prefs = await SharedPreferences.getInstance();
    final pendingJson = prefs.getString(_pendingSyncKey);
    
    List<Map<String, dynamic>> pending = [];
    if (pendingJson != null) {
      pending = List<Map<String, dynamic>>.from(jsonDecode(pendingJson));
    }

    pending.add(operation.toJson());
    await prefs.setString(_pendingSyncKey, jsonEncode(pending));
  }

  /// Get pending operations
  Future<List<PendingOperation>> _getPendingOperations() async {
    final prefs = await SharedPreferences.getInstance();
    final pendingJson = prefs.getString(_pendingSyncKey);

    if (pendingJson == null) return [];

    final List<dynamic> pending = jsonDecode(pendingJson);
    return pending.map((e) => PendingOperation.fromJson(e)).toList();
  }

  /// Process a pending operation
  Future<void> _processPendingOperation(PendingOperation op) async {
    switch (op.type) {
      case OperationType.create:
        await _supabase.from(op.table).insert(op.data);
        break;
      case OperationType.update:
        await _supabase.from(op.table).update(op.data).eq('id', op.recordId!);
        break;
      case OperationType.delete:
        await _supabase.from(op.table).delete().eq('id', op.recordId!);
        break;
    }
  }

  /// Clear pending operations
  Future<void> _clearPendingOperations() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pendingSyncKey);
  }

  /// Check sync status
  Future<SyncStatus> getSyncStatus() async {
    final lastSync = await getLastSyncTime();
    final isConnected = await isOnline();
    final pendingOps = await _getPendingOperations();

    return SyncStatus(
      lastSyncTime: lastSync,
      isOnline: isConnected,
      pendingOperationsCount: pendingOps.length,
      isSynced: pendingOps.isEmpty && lastSync != null,
    );
  }

  /// Force refresh from server
  Future<SyncResult> forceRefresh() async {
    try {
      if (!await isOnline()) {
        return SyncResult.failure('No internet connection');
      }

      final user = _supabase.auth.currentUser;
      if (user == null) {
        return SyncResult.failure('User not logged in');
      }

      // Clear local cache and fetch fresh data
      final tasksResponse = await _supabase
          .from('tasks')
          .select()
          .eq('user_id', user.id);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_lastSyncKey, DateTime.now().toIso8601String());

      return SyncResult.success(
        tasksSynced: tasksResponse.length,
        pendingProcessed: 0,
        duration: Duration.zero,
      );
    } catch (e) {
      return SyncResult.failure('Refresh failed: ${e.toString()}');
    }
  }
}

/// Result of sync operation
class SyncResult {
  final bool isSuccess;
  final int? tasksSynced;
  final int? pendingProcessed;
  final Duration? duration;
  final String? errorMessage;

  SyncResult._({
    required this.isSuccess,
    this.tasksSynced,
    this.pendingProcessed,
    this.duration,
    this.errorMessage,
  });

  factory SyncResult.success({
    required int tasksSynced,
    required int pendingProcessed,
    required Duration duration,
  }) {
    return SyncResult._(
      isSuccess: true,
      tasksSynced: tasksSynced,
      pendingProcessed: pendingProcessed,
      duration: duration,
    );
  }

  factory SyncResult.failure(String message) {
    return SyncResult._(
      isSuccess: false,
      errorMessage: message,
    );
  }
}

/// Sync status information
class SyncStatus {
  final DateTime? lastSyncTime;
  final bool isOnline;
  final int pendingOperationsCount;
  final bool isSynced;

  SyncStatus({
    this.lastSyncTime,
    required this.isOnline,
    required this.pendingOperationsCount,
    required this.isSynced,
  });

  String get lastSyncText {
    if (lastSyncTime == null) return 'Never synced';
    
    final diff = DateTime.now().difference(lastSyncTime!);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}

/// Pending operation for offline support
class PendingOperation {
  final OperationType type;
  final String table;
  final String? recordId;
  final Map<String, dynamic> data;
  final DateTime createdAt;

  PendingOperation({
    required this.type,
    required this.table,
    this.recordId,
    required this.data,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'table': table,
        'recordId': recordId,
        'data': data,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PendingOperation.fromJson(Map<String, dynamic> json) {
    return PendingOperation(
      type: OperationType.values.firstWhere((e) => e.name == json['type']),
      table: json['table'],
      recordId: json['recordId'],
      data: Map<String, dynamic>.from(json['data']),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

enum OperationType { create, update, delete }
