import 'package:equatable/equatable.dart';

/// Domain entity representing support input data
class SupportData extends Equatable {
  final String supportType;
  final String function;
  final int angleDegrees;
  final int angleMinutes;
  final int angleSeconds;
  final String configuration;
  final bool hasTransformation;
  final int actualSupport;
  final int posteriorSupport;
  final double coordinateX;
  final double coordinateY;
  final String level;

  const SupportData({
    required this.supportType,
    required this.function,
    required this.angleDegrees,
    required this.angleMinutes,
    required this.angleSeconds,
    required this.configuration,
    required this.hasTransformation,
    required this.actualSupport,
    required this.posteriorSupport,
    required this.coordinateX,
    required this.coordinateY,
    required this.level,
  });

  @override
  List<Object?> get props => [
        supportType,
        function,
        angleDegrees,
        angleMinutes,
        angleSeconds,
        configuration,
        hasTransformation,
        actualSupport,
        posteriorSupport,
        coordinateX,
        coordinateY,
        level,
      ];
}
