import 'package:equatable/equatable.dart';

class SettingsEntity extends Equatable {
  final bool notificationsEnabled;
  final bool soundEnabled;
  final String reminderTime;
  final String startOfWeek;
  final String autoDeleteCompleted;

  const SettingsEntity({
    this.notificationsEnabled = true,
    this.soundEnabled = true,
    this.reminderTime = '30 min before',
    this.startOfWeek = 'Monday',
    this.autoDeleteCompleted = 'Never',
  });

  SettingsEntity copyWith({
    bool? notificationsEnabled,
    bool? soundEnabled,
    String? reminderTime,
    String? startOfWeek,
    String? autoDeleteCompleted,
  }) {
    return SettingsEntity(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      reminderTime: reminderTime ?? this.reminderTime,
      startOfWeek: startOfWeek ?? this.startOfWeek,
      autoDeleteCompleted: autoDeleteCompleted ?? this.autoDeleteCompleted,
    );
  }

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'notificationsEnabled': notificationsEnabled,
      'soundEnabled': soundEnabled,
      'reminderTime': reminderTime,
      'startOfWeek': startOfWeek,
      'autoDeleteCompleted': autoDeleteCompleted,
    };
  }

  /// Create from JSON
  factory SettingsEntity.fromJson(Map<String, dynamic> json) {
    return SettingsEntity(
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      soundEnabled: json['soundEnabled'] ?? true,
      reminderTime: json['reminderTime'] ?? '30 min before',
      startOfWeek: json['startOfWeek'] ?? 'Monday',
      autoDeleteCompleted: json['autoDeleteCompleted'] ?? 'Never',
    );
  }

  @override
  List<Object?> get props => [
        notificationsEnabled,
        soundEnabled,
        reminderTime,
        startOfWeek,
        autoDeleteCompleted,
      ];
}
