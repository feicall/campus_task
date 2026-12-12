import 'package:campus_task/models/resource.dart';
import 'package:campus_task/models/task.dart';
import 'package:campus_task/repositories/task_repository.dart';
import 'package:campus_task/services/resource_service.dart';

class FakeTaskRepository implements TaskRepository {
  FakeTaskRepository({
    List<Task> initialTasks = const <Task>[],
    this.failLoad = false,
    this.failWrites = false,
  }) : tasks = List<Task>.of(initialTasks);

  List<Task> tasks;
  final bool failLoad;
  final bool failWrites;

  @override
  Future<List<Task>> loadAll() async {
    if (failLoad) throw Exception('Échec de lecture simulé');
    return List<Task>.of(tasks);
  }

  @override
  Future<void> add(Task task) async {
    if (failWrites) throw Exception('Échec d’écriture simulé');
    tasks = <Task>[...tasks, task];
  }

  @override
  Future<void> update(Task task) async {
    if (failWrites) throw Exception('Échec d’écriture simulé');
    tasks = tasks
        .map((current) => current.id == task.id ? task : current)
        .toList();
  }

  @override
  Future<void> remove(String id) async {
    if (failWrites) throw Exception('Échec d’écriture simulé');
    tasks = tasks.where((task) => task.id != id).toList();
  }

  @override
  Future<void> clear() async {
    if (failWrites) throw Exception('Échec d’écriture simulé');
    tasks = <Task>[];
  }
}

class FakeResourceService implements ResourceService {
  FakeResourceService({this.resources = const <Resource>[], this.exception});

  final List<Resource> resources;
  final Object? exception;

  @override
  Future<List<Resource>> fetchResources() async {
    if (exception != null) throw exception!;
    return List<Resource>.of(resources);
  }
}
