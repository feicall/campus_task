class Resource {
  const Resource({required this.id, required this.title});

  final int id;
  final String title;

  factory Resource.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final title = json['title'];

    if (id is! int) {
      throw const FormatException('Champ id invalide : un entier est attendu.');
    }
    if (title is! String) {
      throw const FormatException(
        'Champ title invalide : une chaîne de caractères est attendue.',
      );
    }

    return Resource(id: id, title: title);
  }
}
