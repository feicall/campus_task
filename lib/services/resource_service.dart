import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/resource.dart';

abstract class ResourceService {
  Future<List<Resource>> fetchResources();
}

class HttpResourceService implements ResourceService {
  HttpResourceService({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<List<Resource>> fetchResources() async {
    final uri = Uri.https('jsonplaceholder.typicode.com', '/posts');
    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw HttpStatusException(response.statusCode);
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException(
        'La réponse JSON doit être une liste de ressources.',
      );
    }

    final resources = decoded.take(20).map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException(
          'Une ressource reçue n’est pas un objet JSON valide.',
        );
      }
      return Resource.fromJson(item);
    }).toList();
    return resources;
  }
}

class HttpStatusException implements Exception {
  const HttpStatusException(this.statusCode);

  final int statusCode;
}

class LocalResourceService implements ResourceService {
  @override
  Future<List<Resource>> fetchResources() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return const <Resource>[
      Resource(id: 1, title: 'Documentation officielle Flutter'),
      Resource(id: 2, title: 'Tutoriel Dart pour le développement mobile'),
      Resource(id: 3, title: 'Guide des widgets Material'),
      Resource(id: 4, title: 'Comprendre les listes et les états Flutter'),
      Resource(id: 5, title: 'Architecture MVVM avec ChangeNotifier'),
      Resource(id: 6, title: 'Persistance locale avec SQLite'),
    ];
  }
}
