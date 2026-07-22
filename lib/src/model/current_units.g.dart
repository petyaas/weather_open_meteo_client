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

Map<String, dynamic> _$CurrentUnitsToJson(CurrentUnits instance) =>
    <String, dynamic>{
      'time': ?instance.time,
      'temperature_2m': ?instance.temperature2m,
      'relative_humidity_2m': ?instance.relativeHumidity2m,
      'apparent_temperature': ?instance.apparentTemperature,
      'is_day': ?instance.isDay,
      'precipitation': ?instance.precipitation,
      'rain': ?instance.rain,
      'showers': ?instance.showers,
      'snowfall': ?instance.snowfall,
      'weather_code': ?instance.weatherCode,
      'cloud_cover': ?instance.cloudCover,
      'pressure_msl': ?instance.pressureMsl,
      'surface_pressure': ?instance.surfacePressure,
      'wind_speed_10m': ?instance.windSpeed10m,
      'wind_direction_10m': ?instance.windDirection10m,
      'wind_gusts_10m': ?instance.windGusts10m,
      'interval': ?instance.interval,
    };
