import '../../domain/entities/pole.dart';

/// Data model for Pole with JSON serialization
class PoleModel extends Pole {
  const PoleModel({
    required super.id,
    required super.supportNumber,
    required super.posteriorNumber,
    required super.type,
    required super.structure,
    required super.angle,
    required super.coordinateX,
    required super.coordinateY,
    required super.height,
    required super.load,
    required super.voltageLevel,
  });

  factory PoleModel.fromJson(Map<String, dynamic> json) {
    return PoleModel(
      id: json['id'] as String,
      supportNumber: json['supportNumber'] as int,
      posteriorNumber: json['posteriorNumber'] as int,
      type: json['type'] as String,
      structure: json['structure'] as String,
      angle: json['angle'] as String,
      coordinateX: (json['coordinateX'] as num).toDouble(),
      coordinateY: (json['coordinateY'] as num).toDouble(),
      height: json['height'] as String,
      load: json['load'] as String,
      voltageLevel: json['voltageLevel'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'supportNumber': supportNumber,
      'posteriorNumber': posteriorNumber,
      'type': type,
      'structure': structure,
      'angle': angle,
      'coordinateX': coordinateX,
      'coordinateY': coordinateY,
      'height': height,
      'load': load,
      'voltageLevel': voltageLevel,
    };
  }
}
