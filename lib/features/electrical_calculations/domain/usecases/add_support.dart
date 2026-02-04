import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/pole.dart';
import '../entities/support_data.dart';
import '../repositories/electrical_repository.dart';

/// Use case for adding a new support to the project
class AddSupport implements UseCase<Pole, AddSupportParams> {
  final ElectricalRepository repository;

  AddSupport(this.repository);

  @override
  Future<Either<Failure, Pole>> call(AddSupportParams params) async {
    return await repository.addSupport(params.supportData);
  }
}

class AddSupportParams extends Equatable {
  final SupportData supportData;

  const AddSupportParams({required this.supportData});

  @override
  List<Object?> get props => [supportData];
}
