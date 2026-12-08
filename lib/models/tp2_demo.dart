// ignore_for_file: avoid_print

import 'package:campus_task/models/task.dart';

// Simule un chargement de 2 secondes (comme un appel réseau).
Future<List<Task>> loadTasks() async {
  await Future<void>.delayed(const Duration(seconds: 2));
  return const <Task>[
    Task(id: '1', title: 'Réviser SQL'),
    Task(id: '2', title: 'Préparer le TP Flutter', done: true),
    Task(id: '3', title: 'Rendre le rapport'),
  ];
}

Future<void> main() async {
  print('Chargement...');
  final tasks = await loadTasks();
  print('Tâches chargées : ${tasks.length}');

  final doneTasks = tasks.where((t) => t.done).toList();
  final remaining = tasks.where((t) => !t.done).length;
  print('Terminées : ${doneTasks.length} -> ${doneTasks.first.title}');
  print('Restantes : $remaining');

  // Test de toggle()
  final original = tasks[0];
  final toggled = original.toggle();
  print('Avant toggle : ${original.done}');
  print('Après toggle : ${toggled.done}');
  print('Même objet ? ${identical(original, toggled)}');

  // Null safety : String? peut être null, ?? donne une valeur de secours.
  String? description;
  print(description ?? 'Sans détail');
}
