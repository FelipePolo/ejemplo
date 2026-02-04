import '../models/pole_model.dart';
import '../models/support_data_model.dart';

/// Abstract interface for local data source operations
abstract class LocalDataSource {
  /// Add a new support and return the created pole
  Future<PoleModel> addSupport(SupportDataModel supportData);

  /// Get all supports for a specific voltage level
  Future<List<PoleModel>> getSupports(String voltageLevel);

  /// Get all supports across all voltage levels
  Future<List<PoleModel>> getAllSupports();

  /// Delete a support by ID
  Future<void> deleteSupport(String id);

  /// Update an existing support
  Future<PoleModel> updateSupport(PoleModel pole);
}
