import '../data/fake_tasks.dart';
import '../models/task.dart';
import '../services/database_service.dart';

import 'package:sqflite/sqflite.dart';

abstract class TaskRepository {
  Future<List<Task>> loadAll();

  Future<void> add(Task task);

  Future<void> update(Task task);

  Future<void> remove(String id);

  Future<void> clear();
}

class InMemoryTaskRepository implements TaskRepository {
  List<Task> _tasks = <Task>[];

  @override
  Future<List<Task>> loadAll() async {
    _tasks = List<Task>.of(await loadTasks());
    return List<Task>.of(_tasks);
  }

  @override
  Future<void> add(Task task) async {
    _tasks = <Task>[..._tasks, task];
  }

  @override
  Future<void> update(Task task) async {
    _tasks = _tasks
        .map((current) => current.id == task.id ? task : current)
        .toList();
  }

  @override
  Future<void> remove(String id) async {
    _tasks = _tasks.where((task) => task.id != id).toList();
  }

  @override
  Future<void> clear() async {
    _tasks = <Task>[];
  }
}

class SqliteTaskRepository implements TaskRepository {
  SqliteTaskRepository(this.service);

  final DatabaseService service;

  @override
  Future<List<Task>> loadAll() async {
    final db = await service.database;
    final rows = await db.query('tasks', orderBy: 'rowid');
    return rows
        .map(
          (row) => Task(
            id: row['id'] as String,
            title: row['title'] as String,
            done: row['done'] == 1,
          ),
        )
        .toList();
  }

  @override
  Future<void> add(Task task) async {
    final db = await service.database;
    await db.insert(
      'tasks',
      _toRow(task),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  @override
  Future<void> update(Task task) async {
    final db = await service.database;
    await db.update(
      'tasks',
      _toRow(task),
      where: 'id = ?',
      whereArgs: <Object?>[task.id],
    );
  }

  @override
  Future<void> remove(String id) async {
    final db = await service.database;
    await db.delete('tasks', where: 'id = ?', whereArgs: <Object?>[id]);
  }

  @override
  Future<void> clear() async {
    final db = await service.database;
    await db.delete('tasks');
  }

  Map<String, Object?> _toRow(Task task) {
    return <String, Object?>{
      'id': task.id,
      'title': task.title,
      'done': task.done ? 1 : 0,
    };
  }
}
