import 'dart:async';

import 'package:campus_task/models/resource.dart';
import 'package:campus_task/viewmodels/resource_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

void main() {
  group('ResourceViewModel', () {
    test('load passe de loading à success', () async {
      // Arrange
      final viewModel = ResourceViewModel(
        FakeResourceService(
          resources: const <Resource>[Resource(id: 1, title: 'Flutter')],
        ),
      );

      // Act
      final future = viewModel.load();
      expect(viewModel.status, ResourceStatus.loading);
      await future;

      // Assert
      expect(viewModel.status, ResourceStatus.success);
      expect(viewModel.resources, hasLength(1));
      viewModel.dispose();
    });

    test('load passe à empty pour une liste vide', () async {
      // Arrange
      final viewModel = ResourceViewModel(FakeResourceService());

      // Act
      await viewModel.load();

      // Assert
      expect(viewModel.status, ResourceStatus.empty);
      viewModel.dispose();
    });

    test('load passe à error avec un message timeout', () async {
      // Arrange
      final viewModel = ResourceViewModel(
        FakeResourceService(exception: TimeoutException('délai')),
      );

      // Act
      await viewModel.load();

      // Assert
      expect(viewModel.status, ResourceStatus.error);
      expect(
        viewModel.errorMessage,
        'Le serveur met trop de temps à répondre.',
      );
      viewModel.dispose();
    });

    test('load passe à error pour un autre service en échec', () async {
      // Arrange
      final viewModel = ResourceViewModel(
        FakeResourceService(exception: Exception('hors ligne')),
      );

      // Act
      await viewModel.load();

      // Assert
      expect(viewModel.status, ResourceStatus.error);
      expect(viewModel.errorMessage, contains('Impossible'));
      viewModel.dispose();
    });
  });
}
