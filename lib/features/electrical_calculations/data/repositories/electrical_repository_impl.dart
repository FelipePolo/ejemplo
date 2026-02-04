import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/pole.dart';
import '../../domain/entities/support_data.dart';
import '../../domain/repositories/electrical_repository.dart';
import '../datasources/local_data_source.dart';
import '../models/support_data_model.dart';

/// Implementation of ElectricalRepository
class ElectricalRepositoryImpl implements ElectricalRepository {
  final LocalDataSource localDataSource;

  ElectricalRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Pole>> addSupport(SupportData supportData) async {
    try {
      final supportDataModel = SupportDataModel(
        supportType: supportData.supportType,
        function: supportData.function,
        angleDegrees: supportData.angleDegrees,
        angleMinutes: supportData.angleMinutes,
        angleSeconds: supportData.angleSeconds,
        configuration: supportData.configuration,
        hasTransformation: supportData.hasTransformation,
        actualSupport: supportData.actualSupport,
        posteriorSupport: supportData.posteriorSupport,
        coordinateX: supportData.coordinateX,
        coordinateY: supportData.coordinateY,
        level: supportData.level,
      );

      final pole = await localDataSource.addSupport(supportDataModel);
      return Right(pole);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Pole>>> getSupports(String voltageLevel) async {
    try {
      final poles = await localDataSource.getSupports(voltageLevel);
      return Right(poles);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Pole>>> getAllSupports() async {
    try {
      final poles = await localDataSource.getAllSupports();
      return Right(poles);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSupport(String id) async {
    try {
      await localDataSource.deleteSupport(id);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Pole>> updateSupport(Pole pole) async {
    try {
      // Convert to model if needed
      final updatedPole = await localDataSource.updateSupport(pole as dynamic);
      return Right(updatedPole);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}
