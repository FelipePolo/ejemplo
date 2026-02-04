import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/electrical_repository.dart';

/// Use case for deleting a support from the project
class DeleteSupport implements UseCase<void, DeleteSupportParams> {
  final ElectricalRepository repository;

  DeleteSupport(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteSupportParams params) async {
    return await repository.deleteSupport(params.id);
  }
}

class DeleteSupportParams extends Equatable {
  final String id;

  const DeleteSupportParams({required this.id});

  @override
  List<Object?> get props => [id];
}
