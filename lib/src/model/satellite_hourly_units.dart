import 'package:json_annotation/json_annotation.dart';

part 'satellite_hourly_units.g.dart';

/// Units of each series in [SatelliteHourly].
@JsonSerializable()
class SatelliteHourlyUnits {
  const SatelliteHourlyUnits({
    this.time,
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

  factory SatelliteHourlyUnits.fromJson(Map<String, dynamic> json) =>
      _$SatelliteHourlyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'shortwave_radiation')
  final String? shortwaveRadiation;

  @JsonKey(name: 'diffuse_radiation')
  final String? diffuseRadiation;

  @JsonKey(name: 'direct_radiation')
  final String? directRadiation;

  @JsonKey(name: 'direct_normal_irradiance')
  final String? directNormalIrradiance;

  @JsonKey(name: 'global_tilted_irradiance')
  final String? globalTiltedIrradiance;

  @JsonKey(name: 'shortwave_radiation_clear_sky')
  final String? shortwaveRadiationClearSky;

  @JsonKey(name: 'terrestrial_radiation')
  final String? terrestrialRadiation;

  @JsonKey(name: 'shortwave_radiation_instant')
  final String? shortwaveRadiationInstant;

  @JsonKey(name: 'direct_radiation_instant')
  final String? directRadiationInstant;

  @JsonKey(name: 'diffuse_radiation_instant')
  final String? diffuseRadiationInstant;

  @JsonKey(name: 'direct_normal_irradiance_instant')
  final String? directNormalIrradianceInstant;

  @JsonKey(name: 'shortwave_radiation_clear_sky_instant')
  final String? shortwaveRadiationClearSkyInstant;

  @JsonKey(name: 'global_tilted_irradiance_instant')
  final String? globalTiltedIrradianceInstant;

  @JsonKey(name: 'terrestrial_radiation_instant')
  final String? terrestrialRadiationInstant;

  @JsonKey(name: 'is_day')
  final String? isDay;

  @JsonKey(name: 'sunshine_duration')
  final String? sunshineDuration;

  Map<String, dynamic> toJson() => _$SatelliteHourlyUnitsToJson(this);
}
