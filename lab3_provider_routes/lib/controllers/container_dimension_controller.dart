import 'package:flutter/foundation.dart';

/// Holds the circle radius as global state and validates new values.
class ContainerDimensionController extends ChangeNotifier {
  static const double minRadius = 10;
  static const double maxRadius = 200;

  double _radius = 50.0;
  String? _errorText;

  double get radius => _radius;
  String? get errorText => _errorText;

  void updateRadius(double newRadius) {
    _radius = newRadius;
    notifyListeners();
  }

  /// Validates raw text input. Returns true and updates the radius if valid,
  /// otherwise stores an error message for the UI to show.
  bool tryUpdateFromInput(String input) {
    final value = int.tryParse(input.trim());

    if (input.trim().isEmpty) {
      _errorText = 'Vui lòng nhập bán kính';
    } else if (value == null) {
      _errorText = 'Bán kính chỉ được chứa chữ số';
    } else if (value < minRadius || value > maxRadius) {
      _errorText =
          'Bán kính phải nằm trong khoảng ${minRadius.toInt()} - ${maxRadius.toInt()} px';
    } else {
      _errorText = null;
      updateRadius(value.toDouble());
      return true;
    }

    notifyListeners();
    return false;
  }

  void clearError() {
    if (_errorText == null) return;
    _errorText = null;
    notifyListeners();
  }
}
