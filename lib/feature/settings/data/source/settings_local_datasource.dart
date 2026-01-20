// import 'dart:convert';
// import 'package:injectable/injectable.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../domain/entities/settings_entity.dart';

// abstract class SettingsLocalDataSource {
//   Future<SettingsEntity> getSettings();
//   Future<void> saveSettings(SettingsEntity settings);
//   Future<void> clearSettings();
// }
// // @Singleton(as: SettingsLocalDataSource)
// class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
//   final SharedPreferences sharedPreferences;

//   static const String _settingsKey = 'user_settings';

//   SettingsLocalDataSourceImpl({required this.sharedPreferences});

//   @override
//   Future<SettingsEntity> getSettings() async {
//     final jsonString = sharedPreferences.getString(_settingsKey);
//     if (jsonString != null) {
//       final json = jsonDecode(jsonString) as Map<String, dynamic>;
//       return SettingsEntity.fromJson(json);
//     }
//     return const SettingsEntity();
//   }

//   @override
//   Future<void> saveSettings(SettingsEntity settings) async {
//     final jsonString = jsonEncode(settings.toJson());
//     await sharedPreferences.setString(_settingsKey, jsonString);
//   }

//   @override
//   Future<void> clearSettings() async {
//     await sharedPreferences.remove(_settingsKey);
//   }
// }
