import '../entities/settings_entity.dart';

abstract class SettingsRepository {
  Future<SettingsEntity> getSettings();

  Future<void> saveSettings(SettingsEntity settings);

  Future<void> updateSetting(String key, dynamic value);

  Future<void> resetSettings();

  Future<void> logout();

  Future<void> openHelpSupport();

  Future<bool> syncData();

  Future<String?> exportTasks();
}
