import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../repositories/task_repository.dart';

enum TaskFilter { all, todo, done }

class TaskViewModel extends ChangeNotifier {
  TaskViewModel(this.repository);

  final TaskRepository repository;
  List<Task> _tasks = <Task>[];
  bool _isLoading = true;
  int _loadGeneration = 0;
  bool _disposed = false;
  TaskFilter _filter = TaskFilter.all;
  bool _hasLoadFailed = false;
  String? _errorMessage;

  List<Task> get tasks => List<Task>.unmodifiable(_tasks);
  bool get isLoading => _isLoading;
  int get doneCount => _tasks.where((task) => task.done).length;
  int get totalCount => _tasks.length;
  TaskFilter get filter => _filter;
  bool get hasLoadFailed => _hasLoadFailed;
  String? get errorMessage => _errorMessage;

  List<Task> get visibleTasks => List<Task>.unmodifiable(
    _tasks.where((task) {
      return switch (_filter) {
        TaskFilter.all => true,
        TaskFilter.todo => !task.done,
        TaskFilter.done => task.done,
      };
    }),
  );

  Future<void> load() async {
    final generation = ++_loadGeneration;
    _isLoading = true;
    _hasLoadFailed = false;
    _errorMessage = null;
    notifyListeners();

    try {
      final loadedTasks = await repository.loadAll();
      if (!_disposed && generation == _loadGeneration) {
        _tasks = List<Task>.of(loadedTasks);
        _isLoading = false;
        notifyListeners();
      }
    } catch (_) {
      if (!_disposed && generation == _loadGeneration) {
        _isLoading = false;
        _hasLoadFailed = true;
        _errorMessage =
            'Impossible de charger les tâches. Vérifie la base de données.';
        notifyListeners();
      }
    }
  }

  Future<bool> add(String title) async {
    final cleanTitle = title.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (cleanTitle.isEmpty) return false;

    final task = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: cleanTitle,
    );
    try {
      await repository.add(task);
      _tasks = <Task>[..._tasks, task];
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (_) {
      _errorMessage =
          'Impossible d’ajouter la tâche. Vérifie la base de données.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> toggle(String id) async {
    Task? current;
    for (final task in _tasks) {
      if (task.id == id) current = task;
    }
    if (current == null) return false;

    final toggled = current.toggle();
    try {
      await repository.update(toggled);
      _tasks = _tasks.map((task) => task.id == id ? toggled : task).toList();
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (_) {
      _errorMessage =
          'Impossible de modifier la tâche. Vérifie la base de données.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> clear() async {
    _loadGeneration++;
    try {
      await repository.clear();
      _isLoading = false;
      _tasks = <Task>[];
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (_) {
      _isLoading = false;
      _errorMessage =
          'Impossible de vider la liste. Vérifie la base de données.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> remove(String id) async {
    if (!_tasks.any((task) => task.id == id)) return false;

    try {
      await repository.remove(id);
      _tasks = _tasks.where((task) => task.id != id).toList();
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (_) {
      _errorMessage =
          'Impossible de supprimer la tâche. Vérifie la base de données.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> restore(Task task) async {
    try {
      await repository.add(task);
      _tasks = <Task>[..._tasks, task];
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (_) {
      _errorMessage =
          'Impossible de restaurer la tâche. Vérifie la base de données.';
      notifyListeners();
      return false;
    }
  }

  void setFilter(TaskFilter filter) {
    if (_filter == filter) return;
    _filter = filter;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _loadGeneration++;
    super.dispose();
  }
}
