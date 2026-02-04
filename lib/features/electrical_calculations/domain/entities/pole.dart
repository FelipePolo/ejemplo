import 'package:equatable/equatable.dart';

/// Domain entity representing a pole/support in the electrical system
class Pole extends Equatable {
  final String id;
  final int supportNumber;
  final int posteriorNumber;
  final String type;
  final String structure;
  final String angle;
  final double coordinateX;
  final double coordinateY;
  final String height;
  final String load;
  final String voltageLevel;

  const Pole({
    required this.id,
    required this.supportNumber,
    required this.posteriorNumber,
    required this.type,
    required this.structure,
    required this.angle,
    required this.coordinateX,
    required this.coordinateY,
    required this.height,
    required this.load,
    required this.voltageLevel,
  });

  @override
  List<Object?> get props => [
        id,
        supportNumber,
        posteriorNumber,
        type,
        structure,
        angle,
        coordinateX,
        coordinateY,
        height,
        load,
        voltageLevel,
      ];
}
