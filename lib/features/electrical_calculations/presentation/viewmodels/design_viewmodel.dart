import 'package:flutter/material.dart';
import '../../domain/entities/pole.dart';
import '../../domain/usecases/delete_support.dart';
import '../../domain/usecases/get_supports.dart';

/// ViewModel for the Design tab
/// Manages state for the support data table and voltage level selection
class DesignViewModel extends ChangeNotifier {
  final GetSupports getSupportsUseCase;
  final DeleteSupport deleteSupportUseCase;

  DesignViewModel({
    required this.getSupportsUseCase,
    required this.deleteSupportUseCase,
  });

  // State
  List<Pole> _supports = [];
  String _selectedVoltageLevel = 'MT-34.5 kV';
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<Pole> get supports => _supports;
  String get selectedVoltageLevel => _selectedVoltageLevel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Load supports for the selected voltage level
  Future<void> loadSupports() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await getSupportsUseCase(
      GetSupportsParams(voltageLevel: _selectedVoltageLevel),
    );

    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _supports = [];
      },
      (supports) {
        _supports = supports;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  /// Change the selected voltage level and reload supports
  Future<void> changeVoltageLevel(String voltageLevel) async {
    _selectedVoltageLevel = voltageLevel;
    await loadSupports();
  }

  /// Delete a support by ID
  Future<void> deleteSupport(String id) async {
    final result = await deleteSupportUseCase(DeleteSupportParams(id: id));

    result.fold(
      (failure) {
        _errorMessage = failure.message;
      },
      (_) {
        // Reload supports after deletion
        loadSupports();
      },
    );
  }

  /// Refresh the support list
  Future<void> refresh() async {
    await loadSupports();
  }
}
