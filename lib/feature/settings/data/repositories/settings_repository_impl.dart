// import 'package:injectable/injectable.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../../domain/entities/settings_entity.dart';
// import '../../domain/repositories/settings_repository.dart';
// import '../source/settings_local_datasource.dart';

// // @Singleton(as: SettingsRepository)
// class SettingsRepositoryImpl implements SettingsRepository {
//   final SettingsLocalDataSource localDataSource;
//   final SupabaseClient supabaseClient;

//   SettingsRepositoryImpl({
//     required this.localDataSource,
//     required this.supabaseClient,
//   });

//   @override
//   Future<SettingsEntity> getSettings() async {
//     return await localDataSource.getSettings();
//   }

//   @override
//   Future<void> saveSettings(SettingsEntity settings) async {
//     await localDataSource.saveSettings(settings);
//   }

//   @override
//   Future<void> updateSetting(String key, dynamic value) async {
//     final currentSettings = await getSettings();
    
//     final updatedSettings = switch (key) {
//       'notificationsEnabled' => currentSettings.copyWith(notificationsEnabled: value as bool),
//       'soundEnabled' => currentSettings.copyWith(soundEnabled: value as bool),
//       'reminderTime' => currentSettings.copyWith(reminderTime: value as String),
//       'startOfWeek' => currentSettings.copyWith(startOfWeek: value as String),
//       'autoDeleteCompleted' => currentSettings.copyWith(autoDeleteCompleted: value as String),
//       _ => currentSettings,
//     };

//     await saveSettings(updatedSettings);
//   }

//   @override
//   Future<void> resetSettings() async {
//     await localDataSource.clearSettings();
//   }

//   @override
//   Future<void> logout() async {
//     await localDataSource.clearSettings();
//     await supabaseClient.auth.signOut();
//   }

//   @override
//   Future<void> openHelpSupport() async {
//     // You can change this to your support email or help center URL
//     const supportEmail = 'support@todoapp.com';
//     const subject = 'Help & Support Request';
    
//     final uri = Uri(
//       scheme: 'mailto',
//       path: supportEmail,
//       query: 'subject=$subject',
//     );

//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     }
//   }

//   @override
//   Future<bool> syncData() async {
//     try {
//       // Check if user is authenticated
//       final user = supabaseClient.auth.currentUser;
//       if (user == null) return false;

//       // Here you could implement actual sync logic
//       // For now, we just verify connection
//       await supabaseClient.from('tasks').select().limit(1);
      
//       return true;
//     } catch (e) {
//       return false;
//     }
//   }

//   @override
//   Future<String?> exportTasks() async {
//     try {
//       final user = supabaseClient.auth.currentUser;
//       if (user == null) return null;

//       final response = await supabaseClient
//           .from('tasks')
//           .select()
//           .eq('user_id', user.id);

//       // Convert to JSON string
//       final jsonString = response.toString();
      
//       // In a real app, you would save this to a file
//       // and return the file path
//       return jsonString;
//     } catch (e) {
//       return null;
//     }
//   }
// }
