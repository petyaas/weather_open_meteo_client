// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'satellite_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SatelliteHourly _$SatelliteHourlyFromJson(Map<String, dynamic> json) =>
    SatelliteHourly(
      time: const TimeListConverter().fromJson(json['time'] as List),
      shortwaveRadiation:
          (json['shortwave_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      diffuseRadiation:
          (json['diffuse_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directRadiation:
          (json['direct_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directNormalIrradiance:
          (json['direct_normal_irradiance'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      globalTiltedIrradiance:
          (json['global_tilted_irradiance'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      shortwaveRadiationClearSky:
          (json['shortwave_radiation_clear_sky'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      terrestrialRadiation:
          (json['terrestrial_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      shortwaveRadiationInstant:
          (json['shortwave_radiation_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directRadiationInstant:
          (json['direct_radiation_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      diffuseRadiationInstant:
          (json['diffuse_radiation_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directNormalIrradianceInstant:
          (json['direct_normal_irradiance_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      shortwaveRadiationClearSkyInstant:
          (json['shortwave_radiation_clear_sky_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      globalTiltedIrradianceInstant:
          (json['global_tilted_irradiance_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      terrestrialRadiationInstant:
          (json['terrestrial_radiation_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      isDay:
          (json['is_day'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      sunshineDuration:
          (json['sunshine_duration'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
    );

Map<String, dynamic> _$SatelliteHourlyToJson(
  SatelliteHourly instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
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
