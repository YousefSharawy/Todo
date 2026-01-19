// File: lib/core/services/speech_service.dart

import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

/// Service to handle speech-to-text functionality
/// Provides a clean interface for voice recognition across the app
class SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  bool _isInitialized = false;

  /// Get current listening state
  bool get isListening => _isListening;

  /// Get initialization state
  bool get isInitialized => _isInitialized;

  /// Start listening for speech input
  /// 
  /// Returns true if speech recognition started successfully
  /// 
  /// Callbacks:
  /// - [onResult]: Called when speech is recognized
  /// - [onError]: Called when an error occurs
  /// - [onStatusChange]: Called when listening status changes
  Future<bool> startListening({
    required ValueChanged<String> onResult,
    required ValueChanged<String> onError,
    required VoidCallback onStatusChange,
  }) async {
    try {
      // Initialize speech recognition if not already done
      if (!_isInitialized) {
        _isInitialized = await _initializeSpeech(onError, onStatusChange);
        if (!_isInitialized) return false;
      }

      // Start listening
      _isListening = true;
      onStatusChange();

      await _speech.listen(
        onResult: (result) => onResult(result.recognizedWords),
        listenMode: stt.ListenMode.confirmation,
        cancelOnError: true,
        partialResults: true, // Get results as user speaks
      );

      return true;
    } catch (e) {
      _isListening = false;
      onError('Failed to start listening: ${e.toString()}');
      onStatusChange();
      return false;
    }
  }

  /// Initialize speech recognition
  Future<bool> _initializeSpeech(
    ValueChanged<String> onError,
    VoidCallback onStatusChange,
  ) async {
    try {
      return await _speech.initialize(
        onStatus: (status) => _handleStatusChange(status, onStatusChange),
        onError: (error) => _handleError(error, onError, onStatusChange),
        debugLogging: kDebugMode, // Only log in debug mode
      );
    } catch (e) {
      onError('Speech initialization failed: ${e.toString()}');
      return false;
    }
  }

  /// Handle speech recognition status changes
  void _handleStatusChange(String status, VoidCallback onStatusChange) {
    if (status == 'done' || status == 'notListening') {
      _isListening = false;
      onStatusChange();
    }
  }

  /// Handle speech recognition errors
  void _handleError(
    dynamic error,
    ValueChanged<String> onError,
    VoidCallback onStatusChange,
  ) {
    _isListening = false;
    onError(error.errorMsg ?? 'Unknown error occurred');
    onStatusChange();
  }

  /// Stop listening for speech input
  void stop() {
    if (_isListening) {
      _speech.stop();
      _isListening = false;
    }
  }

  /// Cancel speech recognition and cleanup
  void cancel() {
    if (_isListening) {
      _speech.cancel();
      _isListening = false;
    }
  }

  /// Dispose and cleanup resources
  void dispose() {
    cancel();
    // Note: speech_to_text package doesn't provide a dispose method
    // but we ensure listening is stopped
  }
}