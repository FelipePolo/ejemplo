import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/pole.dart';
import '../entities/support_data.dart';

/// Abstract repository interface for electrical calculations
/// This defines the contract that the data layer must implement
abstract class ElectricalRepository {
  /// Add a new support to the project
  Future<Either<Failure, Pole>> addSupport(SupportData supportData);

  /// Get all supports for a specific voltage level
  Future<Either<Failure, List<Pole>>> getSupports(String voltageLevel);

  /// Get all supports across all voltage levels
  Future<Either<Failure, List<Pole>>> getAllSupports();

  /// Delete a support by ID
  Future<Either<Failure, void>> deleteSupport(String id);

  /// Update an existing support
  Future<Either<Failure, Pole>> updateSupport(Pole pole);
}
