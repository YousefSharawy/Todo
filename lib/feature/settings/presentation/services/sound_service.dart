import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

/// Service for handling sound effects
class SoundService {
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isSoundEnabled = true;

  /// Set sound enabled/disabled
  void setSoundEnabled(bool enabled) {
    _isSoundEnabled = enabled;
  }

  /// Check if sound is enabled
  bool get isSoundEnabled => _isSoundEnabled;

  /// Play notification sound
  Future<void> playNotificationSound() async {
    if (!_isSoundEnabled) return;

    try {
      await _audioPlayer.play(AssetSource('sounds/notification.mp3'));
    } catch (e) {
      // Fallback to system sound
      await HapticFeedback.mediumImpact();
    }
  }

  /// Play success sound
  Future<void> playSuccessSound() async {
    if (!_isSoundEnabled) return;

    try {
      await _audioPlayer.play(AssetSource('sounds/success.mp3'));
    } catch (e) {
      await HapticFeedback.lightImpact();
    }
  }

  /// Play error sound
  Future<void> playErrorSound() async {
    if (!_isSoundEnabled) return;

    try {
      await _audioPlayer.play(AssetSource('sounds/error.mp3'));
    } catch (e) {
      await HapticFeedback.heavyImpact();
    }
  }

  /// Play task complete sound
  Future<void> playTaskCompleteSound() async {
    if (!_isSoundEnabled) return;

    try {
      await _audioPlayer.play(AssetSource('sounds/task_complete.mp3'));
    } catch (e) {
      await HapticFeedback.mediumImpact();
    }
  }

  /// Stop any playing sound
  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  /// Dispose resources
  void dispose() {
    _audioPlayer.dispose();
  }
}
