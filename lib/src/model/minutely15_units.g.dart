// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minutely15_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Minutely15Units _$Minutely15UnitsFromJson(Map<String, dynamic> json) =>
    Minutely15Units(
      time: json['time'] as String?,
      temperature2m: json['temperature_2m'] as String?,
      relativeHumidity2m: json['relative_humidity_2m'] as String?,
      dewPoint2m: json['dew_point_2m'] as String?,
      apparentTemperature: json['apparent_temperature'] as String?,
      precipitation: json['precipitation'] as String?,
      rain: json['rain'] as String?,
      snowfall: json['snowfall'] as String?,
      snowfallHeight: json['snowfall_height'] as String?,
      freezingLevelHeight: json['freezing_level_height'] as String?,
      sunshineDuration: json['sunshine_duration'] as String?,
      weatherCode: json['weather_code'] as String?,
      windSpeed10m: json['wind_speed_10m'] as String?,
      windSpeed80m: json['wind_speed_80m'] as String?,
      windDirection10m: json['wind_direction_10m'] as String?,
      windDirection80m: json['wind_direction_80m'] as String?,
      windGusts10m: json['wind_gusts_10m'] as String?,
      visibility: json['visibility'] as String?,
      cape: json['cape'] as String?,
      lightningPotential: json['lightning_potential'] as String?,
      isDay: json['is_day'] as String?,
      hail: json['hail'] as String?,
      shortwaveRadiation: json['shortwave_radiation'] as String?,
      directRadiation: json['direct_radiation'] as String?,
      diffuseRadiation: json['diffuse_radiation'] as String?,
      directNormalIrradiance: json['direct_normal_irradiance'] as String?,
      globalTiltedIrradiance: json['global_tilted_irradiance'] as String?,
      shortwaveRadiationInstant: json['shortwave_radiation_instant'] as String?,
      directRadiationInstant: json['direct_radiation_instant'] as String?,
      diffuseRadiationInstant: json['diffuse_radiation_instant'] as String?,
      directNormalIrradianceInstant:
          json['direct_normal_irradiance_instant'] as String?,
      globalTiltedIrradianceInstant:
          json['global_tilted_irradiance_instant'] as String?,
    );

Map<String, dynamic> _$Minutely15UnitsToJson(
  Minutely15Units instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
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
