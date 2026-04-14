import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<TaskModel> _tasks = [];
  bool _isLoading = false;
  String? _error;
  String? _filterStatus;
  String? _filterPriority;
  String _sortBy = 'createdAt';

  List<TaskModel> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get filterStatus => _filterStatus;
  String? get filterPriority => _filterPriority;
  String get sortBy => _sortBy;

  List<TaskModel> get filteredTasks {
    var filtered = _tasks;

    if (_filterStatus != null) {
      filtered = filtered
          .where((task) =>
              task.statusDisplay.toLowerCase() == _filterStatus!.toLowerCase())
          .toList();
    }

    if (_filterPriority != null) {
      filtered = filtered
          .where((task) =>
              task.priorityDisplay.toLowerCase() ==
              _filterPriority!.toLowerCase())
          .toList();
    }

    return filtered;
  }

  int get totalTasks => _tasks.length;
  int get completedTasks =>
      _tasks.where((t) => t.status == TaskStatus.completed).length;
  int get pendingTasks =>
      _tasks.where((t) => t.status == TaskStatus.pending).length;
  int get inProgressTasks =>
      _tasks.where((t) => t.status == TaskStatus.inProgress).length;

  Future<void> fetchTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _apiService.getTasks(
        status: _filterStatus,
        priority: _filterPriority,
        sortBy: _sortBy,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createTask({
    required String title,
    String? description,
    required TaskStatus status,
    required TaskPriority priority,
    DateTime? dueDate,
  }) async {
    _error = null;
    notifyListeners();

    try {
      final task = await _apiService.createTask(
        title: title,
        description: description,
        status: _statusToString(status),
        priority: _priorityToString(priority),
        dueDate: dueDate,
      );
      _tasks.insert(0, task);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTask({
    required int id,
    String? title,
    String? description,
    TaskStatus? status,
    TaskPriority? priority,
    DateTime? dueDate,
  }) async {
    _error = null;
    notifyListeners();

    try {
      final task = await _apiService.updateTask(
        id: id,
        title: title,
        description: description,
        status: status != null ? _statusToString(status) : null,
        priority: priority != null ? _priorityToString(priority) : null,
        dueDate: dueDate,
      );

      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        _tasks[index] = task;
      }
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteTask(int id) async {
    _error = null;
    notifyListeners();

    try {
      await _apiService.deleteTask(id);
      _tasks.removeWhere((t) => t.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void setFilterStatus(String? status) {
    _filterStatus = status;
    notifyListeners();
  }

  void setFilterPriority(String? priority) {
    _filterPriority = priority;
    notifyListeners();
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    fetchTasks();
  }

  void clearFilters() {
    _filterStatus = null;
    _filterPriority = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  String _statusToString(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'InProgress';
      case TaskStatus.completed:
        return 'Completed';
    }
  }

  String _priorityToString(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }
}
