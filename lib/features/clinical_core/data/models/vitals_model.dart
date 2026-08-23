import '../../domain/entities/vitals.dart';

class VitalsModel extends Vitals {
  const VitalsModel({
    super.temperature,
    super.bloodPressure,
    super.pulseRate,
    super.respiratoryRate,
    super.weight,
    super.height,
    super.oxygenSaturation,
  });

  factory VitalsModel.fromMap(Map<String, dynamic> map) {
    return VitalsModel(
      temperature: (map['temperature'] as num?)?.toDouble(),
      bloodPressure: map['bloodPressure'] as String?,
      pulseRate: map['pulseRate'] as int?,
      respiratoryRate: map['respiratoryRate'] as int?,
      weight: (map['weight'] as num?)?.toDouble(),
      height: (map['height'] as num?)?.toDouble(),
      oxygenSaturation: (map['oxygenSaturation'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'temperature': temperature,
      'bloodPressure': bloodPressure,
      'pulseRate': pulseRate,
      'respiratoryRate': respiratoryRate,
      'weight': weight,
      'height': height,
      'oxygenSaturation': oxygenSaturation,
    };
  }

  factory VitalsModel.fromEntity(Vitals vitals) {
    return VitalsModel(
      temperature: vitals.temperature,
      bloodPressure: vitals.bloodPressure,
      pulseRate: vitals.pulseRate,
      respiratoryRate: vitals.respiratoryRate,
      weight: vitals.weight,
      height: vitals.height,
      oxygenSaturation: vitals.oxygenSaturation,
    );
  }
}
