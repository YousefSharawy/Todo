import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';

/// Service for exporting tasks to various formats
class ExportService {
  static final ExportService _instance = ExportService._internal();
  factory ExportService() => _instance;
  ExportService._internal();

  final _supabase = Supabase.instance.client;

  /// Export tasks to JSON and share
  Future<ExportResult> exportTasksAsJson() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return ExportResult.failure('User not logged in');
      }

      // Fetch all tasks
      final response = await _supabase
          .from('tasks')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      if (response.isEmpty) {
        return ExportResult.failure('No tasks to export');
      }

      // Create JSON content
      final exportData = {
        'exportedAt': DateTime.now().toIso8601String(),
        'userId': user.id,
        'totalTasks': response.length,
        'tasks': response,
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(exportData);

      // Save to file
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      final file = File('${directory.path}/tasks_export_$timestamp.json');
      await file.writeAsString(jsonString);

      // Share the file
      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'My Tasks Export',
        text: 'Here are my exported tasks from Todo App',
      );

      return ExportResult.success(
        filePath: file.path,
        taskCount: response.length,
      );
    } catch (e) {
      return ExportResult.failure('Export failed: ${e.toString()}');
    }
  }

  /// Export tasks to CSV and share
  Future<ExportResult> exportTasksAsCsv() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return ExportResult.failure('User not logged in');
      }

      // Fetch all tasks
      final response = await _supabase
          .from('tasks')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      if (response.isEmpty) {
        return ExportResult.failure('No tasks to export');
      }

      // Create CSV content
      final buffer = StringBuffer();
      
      // Header
      buffer.writeln('Title,Description,Due Date,Due Time,Status,Created At');

      // Data rows
      for (final task in response) {
        final title = _escapeCsv(task['title'] ?? '');
        final description = _escapeCsv(task['description'] ?? '');
        final dueDate = task['due_date'] ?? '';
        final dueTime = task['due_time'] ?? '';
        final status = task['is_completed'] == true ? 'Completed' : 'Pending';
        final createdAt = task['created_at'] ?? '';

        buffer.writeln('$title,$description,$dueDate,$dueTime,$status,$createdAt');
      }

      // Save to file
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      final file = File('${directory.path}/tasks_export_$timestamp.csv');
      await file.writeAsString(buffer.toString());

      // Share the file
      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'My Tasks Export (CSV)',
        text: 'Here are my exported tasks from Todo App',
      );

      return ExportResult.success(
        filePath: file.path,
        taskCount: response.length,
      );
    } catch (e) {
      return ExportResult.failure('Export failed: ${e.toString()}');
    }
  }

  /// Escape CSV special characters
  String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  /// Export tasks as plain text summary
  Future<ExportResult> exportTasksAsText() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return ExportResult.failure('User not logged in');
      }

      // Fetch all tasks
      final response = await _supabase
          .from('tasks')
          .select()
          .eq('user_id', user.id)
          .order('due_date', ascending: true);

      if (response.isEmpty) {
        return ExportResult.failure('No tasks to export');
      }

      // Create text content
      final buffer = StringBuffer();
      buffer.writeln('═══════════════════════════════════════');
      buffer.writeln('           MY TASKS EXPORT');
      buffer.writeln('═══════════════════════════════════════');
      buffer.writeln('Exported: ${DateFormat('MMM dd, yyyy HH:mm').format(DateTime.now())}');
      buffer.writeln('Total Tasks: ${response.length}');
      buffer.writeln('═══════════════════════════════════════\n');

      int index = 1;
      for (final task in response) {
        final status = task['is_completed'] == true ? '✓' : '○';
        final title = task['title'] ?? 'Untitled';
        final description = task['description'] ?? '';
        final dueDate = task['due_date'] ?? '';
        final dueTime = task['due_time'] ?? '';

        buffer.writeln('$index. [$status] $title');
        if (description.isNotEmpty) {
          buffer.writeln('   📝 $description');
        }
        if (dueDate.isNotEmpty) {
          buffer.writeln('   📅 $dueDate ${dueTime.isNotEmpty ? "at $dueTime" : ""}');
        }
        buffer.writeln('');
        index++;
      }

      buffer.writeln('═══════════════════════════════════════');
      buffer.writeln('       Generated by Todo App');
      buffer.writeln('═══════════════════════════════════════');

      // Share as text
      await Share.share(
        buffer.toString(),
        subject: 'My Tasks Export',
      );

      return ExportResult.success(
        filePath: null,
        taskCount: response.length,
      );
    } catch (e) {
      return ExportResult.failure('Export failed: ${e.toString()}');
    }
  }
}

/// Result of export operation
class ExportResult {
  final bool isSuccess;
  final String? filePath;
  final int? taskCount;
  final String? errorMessage;

  ExportResult._({
    required this.isSuccess,
    this.filePath,
    this.taskCount,
    this.errorMessage,
  });

  factory ExportResult.success({String? filePath, required int taskCount}) {
    return ExportResult._(
      isSuccess: true,
      filePath: filePath,
      taskCount: taskCount,
    );
  }

  factory ExportResult.failure(String message) {
    return ExportResult._(
      isSuccess: false,
      errorMessage: message,
    );
  }
}
