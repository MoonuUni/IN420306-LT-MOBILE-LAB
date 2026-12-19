import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_provider_routes/controllers/container_dimension_controller.dart';

void main() {
  group('ContainerDimensionController', () {
    test('starts at 50', () {
      expect(ContainerDimensionController().radius, 50);
    });

    test('accepts values in range', () {
      final c = ContainerDimensionController();
      expect(c.tryUpdateFromInput('120'), isTrue);
      expect(c.radius, 120);
      expect(c.errorText, isNull);
    });

    test('rejects values out of range', () {
      final c = ContainerDimensionController();
      expect(c.tryUpdateFromInput('5'), isFalse);
      expect(c.tryUpdateFromInput('250'), isFalse);
      expect(c.radius, 50);
      expect(c.errorText, isNotNull);
    });
  });
}
