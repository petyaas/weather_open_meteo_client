// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentUnits _$CurrentUnitsFromJson(Map<String, dynamic> json) => CurrentUnits(
  time: json['time'] as String?,
  temperature2m: json['temperature_2m'] as String?,
  relativeHumidity2m: json['relative_humidity_2m'] as String?,
  apparentTemperature: json['apparent_temperature'] as String?,
  isDay: json['is_day'] as String?,
  precipitation: json['precipitation'] as String?,
  rain: json['rain'] as String?,
  showers: json['showers'] as String?,
  snowfall: json['snowfall'] as String?,
  weatherCode: json['weather_code'] as String?,
  cloudCover: json['cloud_cover'] as String?,
  pressureMsl: json['pressure_msl'] as String?,
  surfacePressure: json['surface_pressure'] as String?,
  windSpeed10m: json['wind_speed_10m'] as String?,
  windDirection10m: json['wind_direction_10m'] as String?,
  windGusts10m: json['wind_gusts_10m'] as String?,
  interval: json['interval'] as String?,
);

Map<String, dynamic> _$CurrentUnitsToJson(
  CurrentUnits instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
  if (instance.temperature2m case final value?) 'temperature_2m': value,
  if (instance.relativeHumidity2m case final value?)
    'relative_humidity_2m': value,
  if (instance.apparentTemperature case final value?)
    'apparent_temperature': value,
  if (instance.isDay case final value?) 'is_day': value,
  if (instance.precipitation case final value?) 'precipitation': value,
  if (instance.rain case final value?) 'rain': value,
  if (instance.showers case final value?) 'showers': value,
  if (instance.snowfall case final value?) 'snowfall': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.cloudCover case final value?) 'cloud_cover': value,
  if (instance.pressureMsl case final value?) 'pressure_msl': value,
  if (instance.surfacePressure case final value?) 'surface_pressure': value,
  if (instance.windSpeed10m case final value?) 'wind_speed_10m': value,
  if (instance.windDirection10m case final value?) 'wind_direction_10m': value,
  if (instance.windGusts10m case final value?) 'wind_gusts_10m': value,
  if (instance.interval case final value?) 'interval': value,
};
