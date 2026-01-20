// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz_data;
// import 'package:permission_handler/permission_handler.dart';

// /// Service for handling local push notifications
// class NotificationService {
//   static final NotificationService _instance = NotificationService._internal();
//   factory NotificationService() => _instance;
//   NotificationService._internal();

//   final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
//   bool _isInitialized = false;

//   /// Initialize notification service
//   Future<void> initialize() async {
//     if (_isInitialized) return;

//     // Initialize timezone
//     tz_data.initializeTimeZones();

//     // Android settings
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

//     // iOS settings
//     const iosSettings = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );

//     const initSettings = InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings,
//     );

//     await _notifications.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: _onNotificationTapped,
//     );

//     _isInitialized = true;
//   }

//   /// Handle notification tap
//   void _onNotificationTapped(NotificationResponse response) {
//     // Handle notification tap - navigate to task details
//     final payload = response.payload;
//     if (payload != null) {
//       // You can navigate to specific task using the payload (task ID)
//       print('Notification tapped with payload: $payload');
//     }
//   }

//   /// Request notification permissions
//   Future<bool> requestPermissions() async {
//     // Request permission using permission_handler
//     final status = await Permission.notification.request();
//     return status.isGranted;
//   }

//   /// Check if notifications are enabled
//   Future<bool> areNotificationsEnabled() async {
//     final status = await Permission.notification.status;
//     return status.isGranted;
//   }

//   /// Schedule a task reminder notification
//   Future<void> scheduleTaskReminder({
//     required int id,
//     required String taskId,
//     required String title,
//     required String body,
//     required DateTime scheduledTime,
//     bool playSound = true,
//   }) async {
//     if (!_isInitialized) await initialize();

//     // Check if scheduled time is in the future
//     if (scheduledTime.isBefore(DateTime.now())) {
//       return;
//     }

//     final androidDetails = AndroidNotificationDetails(
//       'task_reminders',
//       'Task Reminders',
//       channelDescription: 'Notifications for task reminders',
//       importance: Importance.high,
//       priority: Priority.high,
//       playSound: playSound,
//       enableVibration: true,
//       icon: '@mipmap/ic_launcher',
//     );

//     const iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     final details = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );

//     await _notifications.zonedSchedule(
//       id,
//       title,
//       body,
//       tz.TZDateTime.from(scheduledTime, tz.local),
//       details,
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       payload: taskId,
//     );
//   }

//   /// Schedule reminder based on reminder time setting
//   Future<void> scheduleTaskReminderWithSetting({
//     required int id,
//     required String taskId,
//     required String taskTitle,
//     required DateTime dueDateTime,
//     required String reminderTimeSetting,
//     bool playSound = true,
//   }) async {
//     final reminderTime = _calculateReminderTime(dueDateTime, reminderTimeSetting);
    
//     if (reminderTime == null) return;

//     await scheduleTaskReminder(
//       id: id,
//       taskId: taskId,
//       title: 'Task Reminder',
//       body: 'Don\'t forget: $taskTitle',
//       scheduledTime: reminderTime,
//       playSound: playSound,
//     );
//   }

//   /// Calculate reminder time based on setting
//   DateTime? _calculateReminderTime(DateTime dueDateTime, String setting) {
//     switch (setting) {
//       case 'At time of event':
//         return dueDateTime;
//       case '5 min before':
//         return dueDateTime.subtract(const Duration(minutes: 5));
//       case '10 min before':
//         return dueDateTime.subtract(const Duration(minutes: 10));
//       case '15 min before':
//         return dueDateTime.subtract(const Duration(minutes: 15));
//       case '30 min before':
//         return dueDateTime.subtract(const Duration(minutes: 30));
//       case '1 hour before':
//         return dueDateTime.subtract(const Duration(hours: 1));
//       case '2 hours before':
//         return dueDateTime.subtract(const Duration(hours: 2));
//       case '1 day before':
//         return dueDateTime.subtract(const Duration(days: 1));
//       default:
//         return dueDateTime.subtract(const Duration(minutes: 30));
//     }
//   }

//   /// Cancel a specific notification
//   Future<void> cancelNotification(int id) async {
//     await _notifications.cancel(id);
//   }

//   /// Cancel all notifications
//   Future<void> cancelAllNotifications() async {
//     await _notifications.cancelAll();
//   }

//   /// Show immediate notification (for testing)
//   Future<void> showNotification({
//     required int id,
//     required String title,
//     required String body,
//     String? payload,
//     bool playSound = true,
//   }) async {
//     if (!_isInitialized) await initialize();

//     final androidDetails = AndroidNotificationDetails(
//       'task_reminders',
//       'Task Reminders',
//       channelDescription: 'Notifications for task reminders',
//       importance: Importance.high,
//       priority: Priority.high,
//       playSound: playSound,
//     );

//     const iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     final details = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );

//     await _notifications.show(id, title, body, details, payload: payload);
//   }

//   /// Get pending notifications
//   Future<List<PendingNotificationRequest>> getPendingNotifications() async {
//     return await _notifications.pendingNotificationRequests();
//   }
// }
