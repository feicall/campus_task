class Task {
  final String id;
  final String title;
  final bool done;

  const Task({
    required this.id,
    required this.title,
    this.done = false,
  });

  // Ne modifie pas l'ancien objet : en crée un nouveau.
  Task toggle() => Task(id: id, title: title, done: !done);

  @override
  String toString() => 'Task($title, terminée : $done)';
}