import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/resource.dart';
import '../services/resource_service.dart';

enum ResourceStatus { loading, success, empty, error }

class ResourceViewModel extends ChangeNotifier {
  ResourceViewModel(this.service);

  final ResourceService service;
  ResourceStatus _status = ResourceStatus.loading;
  List<Resource> _resources = <Resource>[];
  String? _errorMessage;
  int _loadGeneration = 0;
  bool _disposed = false;

  ResourceStatus get status => _status;
  List<Resource> get resources => List<Resource>.unmodifiable(_resources);
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final generation = ++_loadGeneration;
    _status = ResourceStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final resources = await service.fetchResources();
      if (_disposed || generation != _loadGeneration) return;

      _resources = List<Resource>.of(resources);
      _status = resources.isEmpty
          ? ResourceStatus.empty
          : ResourceStatus.success;
      notifyListeners();
    } catch (error) {
      if (_disposed || generation != _loadGeneration) return;

      _resources = <Resource>[];
      _errorMessage = _messageFor(error);
      _status = ResourceStatus.error;
      notifyListeners();
    }
  }

  String _messageFor(Object error) {
    if (error is TimeoutException) {
      return 'Le serveur met trop de temps à répondre.';
    }
    if (error is http.ClientException) {
      return 'Pas de connexion internet. Vérifie ton réseau puis réessaie.';
    }
    if (error is FormatException) {
      return 'Les données reçues sont illisibles.';
    }
    if (error is HttpStatusException) {
      return 'Le serveur a répondu avec une erreur (code ${error.statusCode}).';
    }
    return 'Impossible de récupérer les ressources pour le moment.';
  }

  @override
  void dispose() {
    _disposed = true;
    _loadGeneration++;
    super.dispose();
  }
}
