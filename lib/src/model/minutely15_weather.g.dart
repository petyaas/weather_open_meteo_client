// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minutely15_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Minutely15Weather _$Minutely15WeatherFromJson(Map<String, dynamic> json) =>
    Minutely15Weather(
      time: const TimeListConverter().fromJson(json['time'] as List),
      temperature2m:
          (json['temperature_2m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      relativeHumidity2m:
          (json['relative_humidity_2m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      dewPoint2m:
          (json['dew_point_2m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      apparentTemperature:
          (json['apparent_temperature'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      precipitation:
          (json['precipitation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      rain:
          (json['rain'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      snowfall:
          (json['snowfall'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      snowfallHeight:
          (json['snowfall_height'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      freezingLevelHeight:
          (json['freezing_level_height'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      sunshineDuration:
          (json['sunshine_duration'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      weatherCode:
          (json['weather_code'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      windSpeed10m:
          (json['wind_speed_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windSpeed80m:
          (json['wind_speed_80m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection10m:
          (json['wind_direction_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection80m:
          (json['wind_direction_80m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windGusts10m:
          (json['wind_gusts_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      visibility:
          (json['visibility'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      cape:
          (json['cape'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      lightningPotential:
          (json['lightning_potential'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      isDay:
          (json['is_day'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      hail:
          (json['hail'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      shortwaveRadiation:
          (json['shortwave_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directRadiation:
          (json['direct_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      diffuseRadiation:
          (json['diffuse_radiation'] as List<dynamic>?)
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
      globalTiltedIrradianceInstant:
          (json['global_tilted_irradiance_instant'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
    );

Map<String, dynamic> _$Minutely15WeatherToJson(
  Minutely15Weather instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
  if (instance.temperature2m case final value?) 'temperature_2m': value,
  if (instance.relativeHumidity2m case final value?)
    'relative_humidity_2m': value,
  if (instance.dewPoint2m case final value?) 'dew_point_2m': value,
  if (instance.apparentTemperature case final value?)
    'apparent_temperature': value,
  if (instance.precipitation case final value?) 'precipitation': value,
  if (instance.rain case final value?) 'rain': value,
  if (instance.snowfall case final value?) 'snowfall': value,
  if (instance.snowfallHeight case final value?) 'snowfall_height': value,
  if (instance.freezingLevelHeight case final value?)
    'freezing_level_height': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.windSpeed10m case final value?) 'wind_speed_10m': value,
  if (instance.windSpeed80m case final value?) 'wind_speed_80m': value,
  if (instance.windDirection10m case final value?) 'wind_direction_10m': value,
  if (instance.windDirection80m case final value?) 'wind_direction_80m': value,
  if (instance.windGusts10m case final value?) 'wind_gusts_10m': value,
  if (instance.visibility case final value?) 'visibility': value,
  if (instance.cape case final value?) 'cape': value,
  if (instance.lightningPotential case final value?)
    'lightning_potential': value,
  if (instance.isDay case final value?) 'is_day': value,
  if (instance.hail case final value?) 'hail': value,
  if (instance.shortwaveRadiation case final value?)
    'shortwave_radiation': value,
  if (instance.directRadiation case final value?) 'direct_radiation': value,
  if (instance.diffuseRadiation case final value?) 'diffuse_radiation': value,
  if (instance.directNormalIrradiance case final value?)
    'direct_normal_irradiance': value,
  if (instance.globalTiltedIrradiance case final value?)
    'global_tilted_irradiance': value,
  if (instance.shortwaveRadiationInstant case final value?)
    'shortwave_radiation_instant': value,
  if (instance.directRadiationInstant case final value?)
    'direct_radiation_instant': value,
  if (instance.diffuseRadiationInstant case final value?)
    'diffuse_radiation_instant': value,
  if (instance.directNormalIrradianceInstant case final value?)
    'direct_normal_irradiance_instant': value,
  if (instance.globalTiltedIrradianceInstant case final value?)
    'global_tilted_irradiance_instant': value,
};
