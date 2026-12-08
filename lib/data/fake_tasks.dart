import '../models/task.dart';

// Simule un chargement de 2 secondes (comme un appel réseau).
Future<List<Task>> loadTasks() async {
  await Future<void>.delayed(const Duration(seconds: 2));
  return const <Task>[
    Task(id: '1', title: 'Réviser SQL'),
    Task(id: '2', title: 'Préparer le TP Flutter', done: true),
    Task(id: '3', title: 'Rendre le rapport'),
  ];
}
