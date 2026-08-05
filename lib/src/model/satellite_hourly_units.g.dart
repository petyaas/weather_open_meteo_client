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
  if (instance.time case final value?) 'time': value,
  if (instance.shortwaveRadiation case final value?)
    'shortwave_radiation': value,
  if (instance.diffuseRadiation case final value?) 'diffuse_radiation': value,
  if (instance.directRadiation case final value?) 'direct_radiation': value,
  if (instance.directNormalIrradiance case final value?)
    'direct_normal_irradiance': value,
  if (instance.globalTiltedIrradiance case final value?)
    'global_tilted_irradiance': value,
  if (instance.shortwaveRadiationClearSky case final value?)
    'shortwave_radiation_clear_sky': value,
  if (instance.terrestrialRadiation case final value?)
    'terrestrial_radiation': value,
  if (instance.shortwaveRadiationInstant case final value?)
    'shortwave_radiation_instant': value,
  if (instance.directRadiationInstant case final value?)
    'direct_radiation_instant': value,
  if (instance.diffuseRadiationInstant case final value?)
    'diffuse_radiation_instant': value,
  if (instance.directNormalIrradianceInstant case final value?)
    'direct_normal_irradiance_instant': value,
  if (instance.shortwaveRadiationClearSkyInstant case final value?)
    'shortwave_radiation_clear_sky_instant': value,
  if (instance.globalTiltedIrradianceInstant case final value?)
    'global_tilted_irradiance_instant': value,
  if (instance.terrestrialRadiationInstant case final value?)
    'terrestrial_radiation_instant': value,
  if (instance.isDay case final value?) 'is_day': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
};
