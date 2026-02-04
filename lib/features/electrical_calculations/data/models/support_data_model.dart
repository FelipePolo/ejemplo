import '../../domain/entities/support_data.dart';

/// Data model for SupportData with JSON serialization
class SupportDataModel extends SupportData {
  const SupportDataModel({
    required super.supportType,
    required super.function,
    required super.angleDegrees,
    required super.angleMinutes,
    required super.angleSeconds,
    required super.configuration,
    required super.hasTransformation,
    required super.actualSupport,
    required super.posteriorSupport,
    required super.coordinateX,
    required super.coordinateY,
    required super.level,
  });

  factory SupportDataModel.fromJson(Map<String, dynamic> json) {
    return SupportDataModel(
      supportType: json['supportType'] as String,
      function: json['function'] as String,
      angleDegrees: json['angleDegrees'] as int,
      angleMinutes: json['angleMinutes'] as int,
      angleSeconds: json['angleSeconds'] as int,
      configuration: json['configuration'] as String,
      hasTransformation: json['hasTransformation'] as bool,
      actualSupport: json['actualSupport'] as int,
      posteriorSupport: json['posteriorSupport'] as int,
      coordinateX: (json['coordinateX'] as num).toDouble(),
      coordinateY: (json['coordinateY'] as num).toDouble(),
      level: json['level'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'supportType': supportType,
      'function': function,
      'angleDegrees': angleDegrees,
      'angleMinutes': angleMinutes,
      'angleSeconds': angleSeconds,
      'configuration': configuration,
      'hasTransformation': hasTransformation,
      'actualSupport': actualSupport,
      'posteriorSupport': posteriorSupport,
      'coordinateX': coordinateX,
      'coordinateY': coordinateY,
      'level': level,
    };
  }
}
