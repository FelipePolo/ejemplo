import 'package:flutter/material.dart';
import '../../domain/entities/support_data.dart';
import '../../domain/usecases/add_support.dart';

/// ViewModel for the Support Input Form
/// Manages form state and validation
class SupportInputViewModel extends ChangeNotifier {
  final AddSupport addSupportUseCase;

  SupportInputViewModel({required this.addSupportUseCase});

  // Form fields
  String _supportType = 'PH-11/500 daN';
  String _function = 'FL - Fin de Linea';
  int _angleDegrees = 0;
  int _angleMinutes = 0;
  int _angleSeconds = 0;
  String _configuration = 'Horizontal';
  bool _hasTransformation = false;
  int _actualSupport = 1;
  int _posteriorSupport = 2;
  double _coordinateX = 0.0;
  double _coordinateY = 0.0;
  String _level = 'MT-13.2 kV';

  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  // Getters
  String get supportType => _supportType;
  String get function => _function;
  int get angleDegrees => _angleDegrees;
  int get angleMinutes => _angleMinutes;
  int get angleSeconds => _angleSeconds;
  String get configuration => _configuration;
  bool get hasTransformation => _hasTransformation;
  int get actualSupport => _actualSupport;
  int get posteriorSupport => _posteriorSupport;
  double get coordinateX => _coordinateX;
  double get coordinateY => _coordinateY;
  String get level => _level;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  // Setters
  void setSupportType(String value) {
    _supportType = value;
    notifyListeners();
  }

  void setFunction(String value) {
    _function = value;
    notifyListeners();
  }

  void setAngleDegrees(int value) {
    _angleDegrees = value;
    notifyListeners();
  }

  void setAngleMinutes(int value) {
    _angleMinutes = value;
    notifyListeners();
  }

  void setAngleSeconds(int value) {
    _angleSeconds = value;
    notifyListeners();
  }

  void setConfiguration(String value) {
    _configuration = value;
    notifyListeners();
  }

  void setHasTransformation(bool value) {
    _hasTransformation = value;
    notifyListeners();
  }

  void setActualSupport(int value) {
    _actualSupport = value;
    notifyListeners();
  }

  void setPosteriorSupport(int value) {
    _posteriorSupport = value;
    notifyListeners();
  }

  void setCoordinateX(double value) {
    _coordinateX = value;
    notifyListeners();
  }

  void setCoordinateY(double value) {
    _coordinateY = value;
    notifyListeners();
  }

  void setLevel(String value) {
    _level = value;
    notifyListeners();
  }

  /// Validate and add support
  Future<bool> addSupport() async {
    if (!_validateForm()) {
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    final supportData = SupportData(
      supportType: _supportType,
      function: _function,
      angleDegrees: _angleDegrees,
      angleMinutes: _angleMinutes,
      angleSeconds: _angleSeconds,
      configuration: _configuration,
      hasTransformation: _hasTransformation,
      actualSupport: _actualSupport,
      posteriorSupport: _posteriorSupport,
      coordinateX: _coordinateX,
      coordinateY: _coordinateY,
      level: _level,
    );

    final result = await addSupportUseCase(
      AddSupportParams(supportData: supportData),
    );

    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _isLoading = false;
        notifyListeners();
      },
      (pole) {
        _successMessage = 'Apoyo agregado exitosamente';
        _isLoading = false;
        _incrementSupports();
        notifyListeners();
      },
    );

    return result.isRight();
  }

  /// Validate form fields
  bool _validateForm() {
    if (_actualSupport <= 0 || _posteriorSupport <= 0) {
      _errorMessage = 'Los números de apoyo deben ser mayores a 0';
      notifyListeners();
      return false;
    }
    return true;
  }

  /// Auto-increment support numbers after successful addition
  void _incrementSupports() {
    _actualSupport++;
    _posteriorSupport++;
  }

  /// Reset form to initial state
  void resetForm() {
    _supportType = 'PH-11/500 daN';
    _function = 'FL - Fin de Linea';
    _angleDegrees = 0;
    _angleMinutes = 0;
    _angleSeconds = 0;
    _configuration = 'Horizontal';
    _hasTransformation = false;
    _actualSupport = 1;
    _posteriorSupport = 2;
    _coordinateX = 0.0;
    _coordinateY = 0.0;
    _level = 'MT-13.2 kV';
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Clear messages
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}
