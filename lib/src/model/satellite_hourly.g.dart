// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'satellite_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SatelliteHourly _$SatelliteHourlyFromJson(
  Map<String, dynamic> json,
) => SatelliteHourly(
  time: const TimeListConverter().fromJson(json['time'] as List),
  shortwaveRadiation: (json['shortwave_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  diffuseRadiation: (json['diffuse_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  directRadiation: (json['direct_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  directNormalIrradiance: (json['direct_normal_irradiance'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  globalTiltedIrradiance: (json['global_tilted_irradiance'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  shortwaveRadiationClearSky:
      (json['shortwave_radiation_clear_sky'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  terrestrialRadiation: (json['terrestrial_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  shortwaveRadiationInstant:
      (json['shortwave_radiation_instant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  directRadiationInstant: (json['direct_radiation_instant'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  diffuseRadiationInstant: (json['diffuse_radiation_instant'] as List<dynamic>?)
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
  isDay: (json['is_day'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toInt())
      .toList(),
  sunshineDuration: (json['sunshine_duration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$SatelliteHourlyToJson(
  SatelliteHourly instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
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
