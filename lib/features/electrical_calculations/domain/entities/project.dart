import 'package:equatable/equatable.dart';
import 'pole.dart';

/// Domain entity representing an electrical project
class Project extends Equatable {
  final String id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Pole> poles;

  const Project({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.poles,
  });

  @override
  List<Object?> get props => [id, name, createdAt, updatedAt, poles];
}
