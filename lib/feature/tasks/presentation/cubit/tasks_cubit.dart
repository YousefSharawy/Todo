import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/domain/use_cases/get_incomplete_tasks.dart';
import 'package:todo/feature/tasks/domain/use_cases/get_tasks_by_data_status.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_states.dart';
import '../../domain/use_cases/add_task.dart';
import '../../domain/use_cases/delete_task.dart';
import '../../domain/use_cases/get_all_tasks.dart';
import '../../domain/use_cases/get_tasks_stream.dart';
import '../../domain/use_cases/get_task_by_id.dart';
import '../../domain/use_cases/get_today_incomplete_tasks.dart';
import '../../domain/use_cases/update_task.dart';

@injectable
class TasksCubit extends Cubit<TasksStates> {
  final GetAllTasks getAllTasks;
  final GetTasksStream getTasksStream;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;
  final GetTaskById getTaskById;
  final GetTodayIncompleteTask getTodayIncompleteTasks;
  final GetIncompleteTasks getIncompleteTasks;
  final GetTasksByDateAndStatus getTasksByDateAndStatus;

  StreamSubscription? _tasksSubscription;
  List<TaskEntity> _cachedTasks = [];
  String? _currentUserId;
  bool _isInitialized = false;

  TasksCubit({
    required this.getAllTasks,
    required this.getTasksStream,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
    required this.getTaskById,
    required this.getTodayIncompleteTasks,
    required this.getIncompleteTasks,
    required this.getTasksByDateAndStatus,
  }) : super(TasksInitial());

  List<TaskEntity> get cachedTasks => List.unmodifiable(_cachedTasks);

  bool get hasData => _cachedTasks.isNotEmpty;

  String? get currentUserId => _currentUserId;

  // ==================== Initialization & Sync ====================

  Future<void> initializeTasks(String userId) async {
    if (_isAlreadyInitialized(userId)) {
      _emitCachedTasksIfAvailable();
      return;
    }

    await _setupUserTasks(userId);
  }

  void startRealtimeSync(String userId) {
    _cancelExistingSubscription();
    _currentUserId = userId;
    _subscribeToTasksStream(userId);
  }

  void stopRealtimeSync() {
    _cancelExistingSubscription();
  }

  void reset() {
    stopRealtimeSync();
    _clearCache();
    _isInitialized = false;
    emit(TasksInitial());
  }

  Future<void> refreshTasks() async {
    if (_currentUserId == null) return;
    await _fetchTasksFromRepository(_currentUserId!);
  }

  // ==================== Filtered Task Fetching ====================

  Future<void> loadTodayIncompleteTasks() async {
    if (_currentUserId == null) {
      emit(TasksError('User not initialized'));
      return;
    }

    emit(TasksLoading());

    final result = await getTodayIncompleteTasks(_currentUserId!);

    result.fold((failure) => emit(TasksError(failure.message)), (tasks) {
      _cachedTasks = tasks;
      emit(GetAllTasksSuccess(tasks));
    });
  }

  Future<void> loadAllIncompleteTasks() async {
    if (_currentUserId == null) {
      emit(TasksError('User not initialized'));
      return;
    }

    emit(TasksLoading());

    final result = await getIncompleteTasks(_currentUserId!);

    result.fold((failure) => emit(TasksError(failure.message)), (tasks) {
      _cachedTasks = tasks;
      emit(GetAllTasksSuccess(tasks));
    });
  }

  /// Fetches tasks by specific date and completion status
  Future<void> loadTasksByDateAndStatus({
    required DateTime date,
    required bool isCompleted,
  }) async {
    if (_currentUserId == null) {
      emit(TasksError('User not initialized'));
      return;
    }

    emit(TasksLoading());

    final result = await getTasksByDateAndStatus(
      userId: _currentUserId!,
      date: date,
      isCompleted: isCompleted,
    );

    result.fold((failure) => emit(TasksError(failure.message)), (tasks) {
      _cachedTasks = tasks;
      emit(GetAllTasksSuccess(tasks));
    });
  }

  // ==================== CRUD Operations ====================

  Future<void> createTask(TaskEntity task) async {
    await _executeTaskOperation<TaskEntity>(
      loading: AddTaskLoading(),
      operation: () => addTask(task),
      onSuccess: (newTask) {
        _addTaskToCache(newTask);
        emit(AddTaskSuccess(newTask));
        emit(GetAllTasksSuccess(_cachedTasks));
      },
    );
  }

  /// Updates a task - this method handles both update operations
  Future<void> modifyTask(TaskEntity task) async {
    await _executeTaskOperation<TaskEntity>(
      loading: UpdateTaskLoading(),
      operation: () => updateTask(task),
      onSuccess: (updatedTask) {
        _updateTaskInCache(updatedTask);
        emit(UpdateTaskSuccess(updatedTask));
        emit(GetAllTasksSuccess(_cachedTasks));
      },
    );
  }

  /// Alias for modifyTask - use this for edit operations
  /// This makes it clear that we're editing a task from the edit screen
  Future<void> editTask(TaskEntity task) async {
    await modifyTask(task);
  }

  Future<void> removeTask(String taskId) async {
    await _executeTaskOperation<void>(
      loading: DeleteTaskLoading(),
      operation: () => deleteTask(taskId),
      onSuccess: (_) {
        _removeTaskFromCache(taskId);
        emit(DeleteTaskSuccess());
        emit(GetAllTasksSuccess(_cachedTasks));
      },
    );
  }

  /// Fetches a single task by ID
  Future<void> fetchTaskById(String taskId) async {
    emit(GetTaskByIdLoading());

    final result = await getTaskById(taskId);

    result.fold(
      (failure) => emit(TasksError(failure.message)),
      (task) => emit(GetTaskByIdSuccess(task)),
    );
  }

  // ==================== Private Helper Methods ====================

  bool _isAlreadyInitialized(String userId) {
    return _isInitialized && _currentUserId == userId;
  }

  void _emitCachedTasksIfAvailable() {
    if (_cachedTasks.isNotEmpty) {
      emit(GetAllTasksSuccess(_cachedTasks));
    }
  }

  /// Sets up tasks for a new user
  Future<void> _setupUserTasks(String userId) async {
    _currentUserId = userId;
    _isInitialized = true;

    await _fetchInitialTasks(userId);
    startRealtimeSync(userId);
  }

  /// Fetches initial tasks from the repository
  Future<void> _fetchInitialTasks(String userId) async {
    if (_cachedTasks.isEmpty) {
      emit(TasksLoading());
    }

    await _fetchTasksFromRepository(userId);
  }

  /// Fetches tasks from repository and updates cache
  Future<void> _fetchTasksFromRepository(String userId) async {
    final result = await getAllTasks(userId);

    result.fold((failure) => emit(TasksError(failure.message)), (tasks) {
      _cachedTasks = tasks;
      emit(GetAllTasksSuccess(tasks));
    });
  }

  /// Subscribes to real-time tasks stream
  void _subscribeToTasksStream(String userId) {
    _tasksSubscription = getTasksStream(
      userId,
    ).listen(_handleStreamData, onError: _handleStreamError);
  }

  /// Handles incoming stream data
  void _handleStreamData(Either<Failure, List<TaskEntity>> either) {
    either.fold(
      (failure) => emit(TasksError(failure.message)),
      (tasks) => _updateCacheIfChanged(tasks),
    );
  }

  /// Handles stream errors
  void _handleStreamError(error) {
    emit(TasksError(error.toString()));
  }

  /// Updates cache only if tasks have changed
  void _updateCacheIfChanged(List<TaskEntity> newTasks) {
    if (!_areTaskListsEqual(_cachedTasks, newTasks)) {
      _cachedTasks = newTasks;
      emit(GetAllTasksSuccess(newTasks));
    }
  }

  /// Checks if two task lists are equal (by taskId)
  bool _areTaskListsEqual(List<TaskEntity> list1, List<TaskEntity> list2) {
    if (list1.length != list2.length) return false;

    for (int i = 0; i < list1.length; i++) {
      if (list1[i].taskId != list2[i].taskId) return false;
    }

    return true;
  }

  void _cancelExistingSubscription() {
    _tasksSubscription?.cancel();
    _tasksSubscription = null;
  }

  void _clearCache() {
    _cachedTasks = [];
    _currentUserId = null;
  }

  // ==================== Cache Management ====================

  /// Adds a task to the cache
  void _addTaskToCache(TaskEntity task) {
    _cachedTasks.add(task);
  }

  /// Updates a task in the cache
  void _updateTaskInCache(TaskEntity updatedTask) {
    final index = _cachedTasks.indexWhere(
      (task) => task.taskId == updatedTask.taskId,
    );

    if (index != -1) {
      _cachedTasks[index] = updatedTask;
    }
  }

  /// Removes a task from the cache
  void _removeTaskFromCache(String taskId) {
    _cachedTasks.removeWhere((task) => task.taskId == taskId);
  }

  // ==================== Generic Task Operation ====================

  /// Executes a task operation with loading state and error handling
  Future<void> _executeTaskOperation<T>({
    required TasksStates loading,
    required Future<Either<Failure, T>> Function() operation,
    required void Function(T) onSuccess,
  }) async {
    final previousState = state;
    emit(loading);

    final result = await operation();

    result.fold((failure) {
      emit(TasksError(failure.message));
      _restorePreviousStateIfNeeded(previousState);
    }, (data) => onSuccess(data));
  }

  /// Restores previous state after an error
  void _restorePreviousStateIfNeeded(TasksStates previousState) {
    if (previousState is GetAllTasksSuccess) {
      emit(previousState);
    }
  }

  // ==================== Lifecycle ====================

  @override
  Future<void> close() {
    stopRealtimeSync();
    return super.close();
  }
}