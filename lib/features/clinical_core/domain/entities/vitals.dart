import 'package:equatable/equatable.dart';

class Vitals extends Equatable {
  final double? temperature;
  final String? bloodPressure;
  final int? pulseRate;
  final int? respiratoryRate;
  final double? weight;
  final double? height;
  final double? oxygenSaturation;

  const Vitals({
    this.temperature,
    this.bloodPressure,
    this.pulseRate,
    this.respiratoryRate,
    this.weight,
    this.height,
    this.oxygenSaturation,
  });

  @override
  List<Object?> get props => <Object?>[
        temperature,
        bloodPressure,
        pulseRate,
        respiratoryRate,
        weight,
        height,
        oxygenSaturation,
      ];
}
