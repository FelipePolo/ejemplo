import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/pole.dart';
import '../repositories/electrical_repository.dart';

/// Use case for getting supports by voltage level
class GetSupports implements UseCase<List<Pole>, GetSupportsParams> {
  final ElectricalRepository repository;

  GetSupports(this.repository);

  @override
  Future<Either<Failure, List<Pole>>> call(GetSupportsParams params) async {
    if (params.voltageLevel.isEmpty) {
      return await repository.getAllSupports();
    }
    return await repository.getSupports(params.voltageLevel);
  }
}

class GetSupportsParams extends Equatable {
  final String voltageLevel;

  const GetSupportsParams({this.voltageLevel = ''});

  @override
  List<Object?> get props => [voltageLevel];
}
