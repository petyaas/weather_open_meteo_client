// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'satellite_hourly_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SatelliteHourlyUnits _$SatelliteHourlyUnitsFromJson(
  Map<String, dynamic> json,
) => SatelliteHourlyUnits(
  time: json['time'] as String?,
  shortwaveRadiation: json['shortwave_radiation'] as String?,
  diffuseRadiation: json['diffuse_radiation'] as String?,
  directRadiation: json['direct_radiation'] as String?,
  directNormalIrradiance: json['direct_normal_irradiance'] as String?,
  globalTiltedIrradiance: json['global_tilted_irradiance'] as String?,
  shortwaveRadiationClearSky: json['shortwave_radiation_clear_sky'] as String?,
  terrestrialRadiation: json['terrestrial_radiation'] as String?,
  shortwaveRadiationInstant: json['shortwave_radiation_instant'] as String?,
  directRadiationInstant: json['direct_radiation_instant'] as String?,
  diffuseRadiationInstant: json['diffuse_radiation_instant'] as String?,
  directNormalIrradianceInstant:
      json['direct_normal_irradiance_instant'] as String?,
  shortwaveRadiationClearSkyInstant:
      json['shortwave_radiation_clear_sky_instant'] as String?,
  globalTiltedIrradianceInstant:
      json['global_tilted_irradiance_instant'] as String?,
  terrestrialRadiationInstant: json['terrestrial_radiation_instant'] as String?,
  isDay: json['is_day'] as String?,
  sunshineDuration: json['sunshine_duration'] as String?,
);

Map<String, dynamic> _$SatelliteHourlyUnitsToJson(
  SatelliteHourlyUnits instance,
) => <String, dynamic>{
  'time': ?instance.time,
  'shortwave_radiation': ?instance.shortwaveRadiation,
  'diffuse_radiation': ?instance.diffuseRadiation,
  'direct_radiation': ?instance.directRadiation,
  'direct_normal_irradiance': ?instance.directNormalIrradiance,
  'global_tilted_irradiance': ?instance.globalTiltedIrradiance,
  'shortwave_radiation_clear_sky': ?instance.shortwaveRadiationClearSky,
  'terrestrial_radiation': ?instance.terrestrialRadiation,
  'shortwave_radiation_instant': ?instance.shortwaveRadiationInstant,
  'direct_radiation_instant': ?instance.directRadiationInstant,
  'diffuse_radiation_instant': ?instance.diffuseRadiationInstant,
  'direct_normal_irradiance_instant': ?instance.directNormalIrradianceInstant,
  'shortwave_radiation_clear_sky_instant':
      ?instance.shortwaveRadiationClearSkyInstant,
  'global_tilted_irradiance_instant': ?instance.globalTiltedIrradianceInstant,
  'terrestrial_radiation_instant': ?instance.terrestrialRadiationInstant,
  'is_day': ?instance.isDay,
  'sunshine_duration': ?instance.sunshineDuration,
};
