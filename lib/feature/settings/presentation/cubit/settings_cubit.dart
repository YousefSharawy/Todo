import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/feature/settings/presentation/cubit/settings_states.dart';
import '../../domain/entities/settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import 'package:path/path.dart' as path;

// ============================================
// STATE
// ============================================

enum SettingsStatus { initial, loading, loaded, error }

class SettingsState extends Equatable {
  final SettingsEntity settings;
  final SettingsStatus status;
  final String? errorMessage;
  final bool isLoggingOut;
  final bool isSyncing;

  const SettingsState({
    this.settings = const SettingsEntity(),
    this.status = SettingsStatus.initial,
    this.errorMessage,
    this.isLoggingOut = false,
    this.isSyncing = false,
  });

  // Convenience getters
  bool get notificationsEnabled => settings.notificationsEnabled;
  bool get soundEnabled => settings.soundEnabled;
  String get reminderTime => settings.reminderTime;
  String get startOfWeek => settings.startOfWeek;
  String get autoDeleteCompleted => settings.autoDeleteCompleted;

  SettingsState copyWith({
    SettingsEntity? settings,
    SettingsStatus? status,
    String? errorMessage,
    bool? isLoggingOut,
    bool? isSyncing,
    bool clearError = false,
  }) {
    return SettingsState(
      settings: settings ?? this.settings,
      status: status ?? this.status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isLoggingOut: isLoggingOut ?? this.isLoggingOut,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }

  @override
  List<Object?> get props => [settings, status, errorMessage, isLoggingOut, isSyncing];
}

// ============================================
// CUBIT
// ============================================

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepository repository;

  SettingsCubit({required this.repository}) : super(const SettingsState());

  Future<void> loadSettings() async {
    emit(state.copyWith(status: SettingsStatus.loading));
    
    try {
      final settings = await repository.getSettings();
      emit(state.copyWith(
        settings: settings,
        status: SettingsStatus.loaded,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SettingsStatus.error,
        errorMessage: 'Failed to load settings',
      ));
    }
  }

  /// Toggle notifications
  Future<void> toggleNotifications(bool value) async {
    final updatedSettings = state.settings.copyWith(notificationsEnabled: value);
    emit(state.copyWith(settings: updatedSettings));
    await repository.saveSettings(updatedSettings);
  }

  /// Toggle sound
  Future<void> toggleSound(bool value) async {
    final updatedSettings = state.settings.copyWith(soundEnabled: value);
    emit(state.copyWith(settings: updatedSettings));
    await repository.saveSettings(updatedSettings);
  }

  /// Set reminder time
  Future<void> setReminderTime(String value) async {
    final updatedSettings = state.settings.copyWith(reminderTime: value);
    emit(state.copyWith(settings: updatedSettings));
    await repository.saveSettings(updatedSettings);
  }

  /// Set start of week
  Future<void> setStartOfWeek(String value) async {
    final updatedSettings = state.settings.copyWith(startOfWeek: value);
    emit(state.copyWith(settings: updatedSettings));
    await repository.saveSettings(updatedSettings);
  }

  /// Set auto-delete completed
  Future<void> setAutoDeleteCompleted(String value) async {
    final updatedSettings = state.settings.copyWith(autoDeleteCompleted: value);
    emit(state.copyWith(settings: updatedSettings));
    await repository.saveSettings(updatedSettings);
  }

  /// Sync data
  Future<bool> syncData() async {
    emit(state.copyWith(isSyncing: true));
    
    try {
      final success = await repository.syncData();
      emit(state.copyWith(isSyncing: false));
      return success;
    } catch (e) {
      emit(state.copyWith(isSyncing: false));
      return false;
    }
  }

  /// Export tasks
  Future<String?> exportTasks() async {
    try {
      return await repository.exportTasks();
    } catch (e) {
      return null;
    }
  }

  /// Open help & support
  Future<void> openHelpSupport() async {
    await repository.openHelpSupport();
  }

  /// Logout
  String? imageUrl;
  static const String _profileImageUrlKey = "profileImageUrl";
  static const String _fileNameKey = "profileImageFileName";
  static const String _bucketName = "profileimages";

  Future<void> logOut() async {
    try {
      print("Starting logout...");
      emit(LogOutLoading() as SettingsState);
      await Supabase.instance.client.auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("stayHome", false);

      print("Logout successful");
      emit(LogOutSuccess() as SettingsState);
    } catch (e) {
      print("Logout error: $e");
      emit(LogOutError(e.toString()) as SettingsState);
    }
  }

  Future<void> pickImage() async {
    try {
      print("Starting image picker...");
      emit(ImageLoading() as SettingsState);

      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (pickedFile == null) {
        print("No image selected");
        emit(SettingsInitial() as SettingsState);
        return;
      }

      print("Image picked: ${pickedFile.path}");
      await uploadImageToSupabase(pickedFile.path);
    } catch (e) {
      print("Pick image error: $e");
      emit(ImageLoadedError(e.toString()) as SettingsState);
    }
  }

  Future<void> uploadImageToSupabase(String imagePath) async {
    try {
      print("Starting upload to Supabase...");
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) {
        print("User not authenticated");
        emit(ImageLoadedError("User not authenticated") as SettingsState);
        return;
      }

      print("User ID: ${user.id}");
      print("User email: ${user.email}");
      print("User role: ${user.role}");

      // Check if user session is valid
      final session = Supabase.instance.client.auth.currentSession;
      if (session == null) {
        print("No valid session found");
        emit(ImageLoadedError("No valid session") as SettingsState);
        return;
      }
      print("Session expires at: ${session.expiresAt}");
      final file = File(imagePath);
      final fileExtension = path.extension(imagePath);

      // SOLUTION 1: Add timestamp to filename to avoid cache issues
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${user.id}/profile_$timestamp$fileExtension';
      print("File name: $fileName");

      // Delete previous image if exists
      final prefs = await SharedPreferences.getInstance();
      final oldFileName = prefs.getString(_fileNameKey);
      if (oldFileName != null) {
        try {
          print("Deleting old image: $oldFileName");
          await Supabase.instance.client.storage.from(_bucketName).remove([
            oldFileName,
          ]);
          print("Old image deleted");
        } catch (e) {
          print("Error deleting old image: $e");
          // Continue even if deletion fails
        }
      }

      // Upload new image
      print("Uploading new image...");
      final uploadResult = await Supabase.instance.client.storage
          .from(_bucketName)
          .upload(fileName, file);
      print("Upload result: $uploadResult");

      // Get public URL
      print("Getting public URL...");
      final publicUrl = Supabase.instance.client.storage
          .from(_bucketName)
          .getPublicUrl(fileName);
      print("Public URL: $publicUrl");

      // Save URL and filename to SharedPreferences
      await prefs.setString(_profileImageUrlKey, publicUrl);
      await prefs.setString(_fileNameKey, fileName);

      imageUrl = publicUrl;
      print("Image uploaded successfully");
      emit(ImageLoadedSuccess() as SettingsState);
    } catch (e) {
      print("Upload error: $e");
      emit(ImageLoadedError(e.toString()) as SettingsState);
    }
  }

  Future<void> loadImage() async {
    try {
      print("Loading image...");
      final prefs = await SharedPreferences.getInstance();
      final savedImageUrl = prefs.getString(_profileImageUrlKey);
      print("Saved image URL: $savedImageUrl");

      if (savedImageUrl != null && savedImageUrl.isNotEmpty) {
        imageUrl = savedImageUrl;
        print("Image loaded successfully");
        emit(ImageLoadedSuccess() as SettingsState);
      } else {
        print("No image URL found");
        imageUrl = null;
        emit(SettingsInitial() as SettingsState);
      }
    } catch (e) {
      print("Load image error: $e");
      emit(ImageLoadedError(e.toString()) as SettingsState);
    }
  }

  Future<void> deleteImage() async {
    try {
      print("Starting image deletion...");
      emit(ImageLoading() as SettingsState);

      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) {
        print("User not authenticated for deletion");
        emit(ImageLoadedError("User not authenticated") as SettingsState);
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final fileName = prefs.getString(_fileNameKey);
      print("Filename to delete: $fileName");

      if (fileName != null) {
        // Delete from Supabase storage
        print("Deleting from Supabase...");
        await Supabase.instance.client.storage.from(_bucketName).remove([
          fileName,
        ]);
        print("Deleted from Supabase");
      }

      await prefs.remove(_profileImageUrlKey);
      await prefs.remove(_fileNameKey);

      imageUrl = null;
      print("Image deletion completed");
      emit(SettingsInitial() as SettingsState);
    } catch (e) {
      print("Delete image error: $e");
      emit(ImageLoadedError(e.toString()) as SettingsState);
    }
  }

}
