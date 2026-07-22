import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'satellite_hourly.g.dart';

/// Hourly satellite radiation series.
@JsonSerializable()
class SatelliteHourly {
  const SatelliteHourly({
    required this.time,
    this.shortwaveRadiation,
    this.diffuseRadiation,
    this.directRadiation,
    this.directNormalIrradiance,
    this.globalTiltedIrradiance,
    this.shortwaveRadiationClearSky,
    this.terrestrialRadiation,
    this.shortwaveRadiationInstant,
    this.directRadiationInstant,
    this.diffuseRadiationInstant,
    this.directNormalIrradianceInstant,
    this.shortwaveRadiationClearSkyInstant,
    this.globalTiltedIrradianceInstant,
    this.terrestrialRadiationInstant,
    this.isDay,
    this.sunshineDuration,
  });

  factory SatelliteHourly.fromJson(Map<String, dynamic> json) =>
      _$SatelliteHourlyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'shortwave_radiation')
  final List<double?>? shortwaveRadiation;

  @JsonKey(name: 'diffuse_radiation')
  final List<double?>? diffuseRadiation;

  @JsonKey(name: 'direct_radiation')
  final List<double?>? directRadiation;

  @JsonKey(name: 'direct_normal_irradiance')
  final List<double?>? directNormalIrradiance;

  @JsonKey(name: 'global_tilted_irradiance')
  final List<double?>? globalTiltedIrradiance;

  @JsonKey(name: 'shortwave_radiation_clear_sky')
  final List<double?>? shortwaveRadiationClearSky;

  @JsonKey(name: 'terrestrial_radiation')
  final List<double?>? terrestrialRadiation;

  @JsonKey(name: 'shortwave_radiation_instant')
  final List<double?>? shortwaveRadiationInstant;

  @JsonKey(name: 'direct_radiation_instant')
  final List<double?>? directRadiationInstant;

  @JsonKey(name: 'diffuse_radiation_instant')
  final List<double?>? diffuseRadiationInstant;

  @JsonKey(name: 'direct_normal_irradiance_instant')
  final List<double?>? directNormalIrradianceInstant;

  @JsonKey(name: 'shortwave_radiation_clear_sky_instant')
  final List<double?>? shortwaveRadiationClearSkyInstant;

  @JsonKey(name: 'global_tilted_irradiance_instant')
  final List<double?>? globalTiltedIrradianceInstant;

  @JsonKey(name: 'terrestrial_radiation_instant')
  final List<double?>? terrestrialRadiationInstant;

  @JsonKey(name: 'is_day')
  final List<int?>? isDay;

  @JsonKey(name: 'sunshine_duration')
  final List<double?>? sunshineDuration;

  Map<String, dynamic> toJson() => _$SatelliteHourlyToJson(this);
}
