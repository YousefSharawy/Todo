// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:url_launcher/url_launcher.dart';

// import 'notification_service.dart';
// import 'sound_service.dart';
// import 'sync_service.dart';
// import 'export_service.dart';

// /// Main settings service that coordinates all setting-related functionality
// class SettingsService {
//   static final SettingsService _instance = SettingsService._internal();
//   factory SettingsService() => _instance;
//   SettingsService._internal();

//   // Sub-services
//   final notificationService = NotificationService();
//   final soundService = SoundService();
//   final syncService = SyncService();
//   final exportService = ExportService();

//   // Storage keys
//   static const String _settingsKey = 'app_settings';
//   static const String _supportEmail = 'support@todoapp.com';
//   static const String _helpUrl = 'https://todoapp.com/help';

//   /// Initialize all services
//   Future<void> initialize() async {
//     await notificationService.initialize();
//   }

//   /// Load settings from storage
//   Future<SettingsData> loadSettings() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final jsonString = prefs.getString(_settingsKey);

//       if (jsonString != null) {
//         final json = jsonDecode(jsonString) as Map<String, dynamic>;
//         final settings = SettingsData.fromJson(json);
        
//         // Apply settings to services
//         soundService.setSoundEnabled(settings.soundEnabled);
        
//         return settings;
//       }
//     } catch (e) {
//       // Return defaults on error
//     }
//     return const SettingsData();
//   }

//   /// Save settings to storage
//   Future<void> saveSettings(SettingsData settings) async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final jsonString = jsonEncode(settings.toJson());
//       await prefs.setString(_settingsKey, jsonString);

//       // Apply settings to services
//       soundService.setSoundEnabled(settings.soundEnabled);
//     } catch (e) {
//       // Handle error silently
//     }
//   }

//   /// Toggle push notifications
//   Future<bool> toggleNotifications(bool enable) async {
//     if (enable) {
//       // Request permission
//       final granted = await notificationService.requestPermissions();
//       return granted;
//     } else {
//       // Cancel all notifications
//       await notificationService.cancelAllNotifications();
//       return true;
//     }
//   }

//   /// Check if notifications are enabled at system level
//   Future<bool> areNotificationsEnabled() async {
//     return await notificationService.areNotificationsEnabled();
//   }

//   /// Schedule notification for a task
//   Future<void> scheduleTaskNotification({
//     required String taskId,
//     required String taskTitle,
//     required DateTime dueDateTime,
//     required String reminderTime,
//     required bool soundEnabled,
//   }) async {
//     // Generate notification ID from task ID
//     final notificationId = taskId.hashCode.abs();

//     await notificationService.scheduleTaskReminderWithSetting(
//       id: notificationId,
//       taskId: taskId,
//       taskTitle: taskTitle,
//       dueDateTime: dueDateTime,
//       reminderTimeSetting: reminderTime,
//       playSound: soundEnabled,
//     );
//   }

//   /// Cancel notification for a task
//   Future<void> cancelTaskNotification(String taskId) async {
//     final notificationId = taskId.hashCode.abs();
//     await notificationService.cancelNotification(notificationId);
//   }

//   /// Open help & support
//   Future<bool> openHelpSupport({bool useEmail = true}) async {
//     try {
//       if (useEmail) {
//         final uri = Uri(
//           scheme: 'mailto',
//           path: _supportEmail,
//           query: _encodeQueryParameters({
//             'subject': 'Help & Support Request - Todo App',
//             'body': 'Please describe your issue:\n\n\n---\nApp Version: 1.0.0\nPlatform: ${_getPlatform()}',
//           }),
//         );

//         if (await canLaunchUrl(uri)) {
//           await launchUrl(uri);
//           return true;
//         }
//       }

//       // Fallback to help URL
//       final helpUri = Uri.parse(_helpUrl);
//       if (await canLaunchUrl(helpUri)) {
//         await launchUrl(helpUri, mode: LaunchMode.externalApplication);
//         return true;
//       }

//       return false;
//     } catch (e) {
//       return false;
//     }
//   }

//   String _encodeQueryParameters(Map<String, String> params) {
//     return params.entries
//         .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
//         .join('&');
//   }

//   String _getPlatform() {
//     // You can use Platform.isIOS/isAndroid for actual platform detection
//     return 'Mobile';
//   }

//   /// Sync data with server
//   Future<SyncResult> syncData() async {
//     return await syncService.syncData();
//   }

//   /// Get sync status
//   Future<SyncStatus> getSyncStatus() async {
//     return await syncService.getSyncStatus();
//   }

//   /// Export tasks
//   Future<ExportResult> exportTasks({ExportFormat format = ExportFormat.json}) async {
//     switch (format) {
//       case ExportFormat.json:
//         return await exportService.exportTasksAsJson();
//       case ExportFormat.csv:
//         return await exportService.exportTasksAsCsv();
//       case ExportFormat.text:
//         return await exportService.exportTasksAsText();
//     }
//   }

//   /// Logout user
//   Future<void> logout() async {
//     try {
//       // Cancel all notifications
//       await notificationService.cancelAllNotifications();

//       // Clear settings
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.remove(_settingsKey);

//       // Sign out from Supabase
//       await Supabase.instance.client.auth.signOut();
//     } catch (e) {
//       // Force sign out even on error
//       await Supabase.instance.client.auth.signOut();
//     }
//   }

//   /// Test notification (for settings screen)
//   Future<void> testNotification() async {
//     await notificationService.showNotification(
//       id: 0,
//       title: 'Test Notification',
//       body: 'Notifications are working correctly!',
//       playSound: soundService.isSoundEnabled,
//     );
//   }

//   /// Play test sound
//   Future<void> testSound() async {
//     await soundService.playNotificationSound();
//   }
// }

// /// Export format options
// enum ExportFormat { json, csv, text }

// /// Settings data model
// class SettingsData {
//   final bool notificationsEnabled;
//   final bool soundEnabled;
//   final String reminderTime;
//   final String startOfWeek;
//   final String autoDeleteCompleted;

//   const SettingsData({
//     this.notificationsEnabled = true,
//     this.soundEnabled = true,
//     this.reminderTime = '30 min before',
//     this.startOfWeek = 'Monday',
//     this.autoDeleteCompleted = 'Never',
//   });

//   SettingsData copyWith({
//     bool? notificationsEnabled,
//     bool? soundEnabled,
//     String? reminderTime,
//     String? startOfWeek,
//     String? autoDeleteCompleted,
//   }) {
//     return SettingsData(
//       notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
//       soundEnabled: soundEnabled ?? this.soundEnabled,
//       reminderTime: reminderTime ?? this.reminderTime,
//       startOfWeek: startOfWeek ?? this.startOfWeek,
//       autoDeleteCompleted: autoDeleteCompleted ?? this.autoDeleteCompleted,
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         'notificationsEnabled': notificationsEnabled,
//         'soundEnabled': soundEnabled,
//         'reminderTime': reminderTime,
//         'startOfWeek': startOfWeek,
//         'autoDeleteCompleted': autoDeleteCompleted,
//       };

//   factory SettingsData.fromJson(Map<String, dynamic> json) {
//     return SettingsData(
//       notificationsEnabled: json['notificationsEnabled'] ?? true,
//       soundEnabled: json['soundEnabled'] ?? true,
//       reminderTime: json['reminderTime'] ?? '30 min before',
//       startOfWeek: json['startOfWeek'] ?? 'Monday',
//       autoDeleteCompleted: json['autoDeleteCompleted'] ?? 'Never',
//     );
//   }
// }
