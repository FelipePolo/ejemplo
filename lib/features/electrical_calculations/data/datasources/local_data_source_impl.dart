import '../../../../core/error/exceptions.dart';
import '../models/pole_model.dart';
import '../models/support_data_model.dart';
import 'local_data_source.dart';

/// Implementation of LocalDataSource using in-memory storage
class LocalDataSourceImpl implements LocalDataSource {
  // In-memory storage for poles
  final List<PoleModel> _poles = [];
  int _nextId = 1;

  @override
  Future<PoleModel> addSupport(SupportDataModel supportData) async {
    try {
      // Convert support data to pole
      final pole = PoleModel(
        id: _nextId.toString(),
        supportNumber: supportData.actualSupport,
        posteriorNumber: supportData.posteriorSupport,
        type: supportData.supportType,
        structure: supportData.function,
        angle:
            '${supportData.angleDegrees}°${supportData.angleMinutes}\'${supportData.angleSeconds}"',
        coordinateX: supportData.coordinateX,
        coordinateY: supportData.coordinateY,
        height: '11m', // Default value, can be calculated
        load: '500 daN', // Default value, can be calculated
        voltageLevel: supportData.level,
      );

      _poles.add(pole);
      _nextId++;

      return pole;
    } catch (e) {
      throw CacheException('Failed to add support: ${e.toString()}');
    }
  }

  @override
  Future<List<PoleModel>> getSupports(String voltageLevel) async {
    try {
      return _poles.where((pole) => pole.voltageLevel == voltageLevel).toList();
    } catch (e) {
      throw CacheException('Failed to get supports: ${e.toString()}');
    }
  }

  @override
  Future<List<PoleModel>> getAllSupports() async {
    try {
      return List.from(_poles);
    } catch (e) {
      throw CacheException('Failed to get all supports: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteSupport(String id) async {
    try {
      _poles.removeWhere((pole) => pole.id == id);
    } catch (e) {
      throw CacheException('Failed to delete support: ${e.toString()}');
    }
  }

  @override
  Future<PoleModel> updateSupport(PoleModel pole) async {
    try {
      final index = _poles.indexWhere((p) => p.id == pole.id);
      if (index == -1) {
        throw CacheException('Support not found');
      }
      _poles[index] = pole;
      return pole;
    } catch (e) {
      throw CacheException('Failed to update support: ${e.toString()}');
    }
  }
}
