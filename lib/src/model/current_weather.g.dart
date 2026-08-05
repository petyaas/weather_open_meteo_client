// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentWeather _$CurrentWeatherFromJson(Map<String, dynamic> json) =>
    CurrentWeather(
      time: const TimeConverter().fromJson(json['time'] as Object),
      interval: (json['interval'] as num?)?.toInt(),
      temperature2m: (json['temperature_2m'] as num?)?.toDouble(),
      relativeHumidity2m: (json['relative_humidity_2m'] as num?)?.toDouble(),
      apparentTemperature: (json['apparent_temperature'] as num?)?.toDouble(),
      isDay: (json['is_day'] as num?)?.toInt(),
      precipitation: (json['precipitation'] as num?)?.toDouble(),
      rain: (json['rain'] as num?)?.toDouble(),
      showers: (json['showers'] as num?)?.toDouble(),
      snowfall: (json['snowfall'] as num?)?.toDouble(),
      weatherCode: (json['weather_code'] as num?)?.toInt(),
      cloudCover: (json['cloud_cover'] as num?)?.toDouble(),
      pressureMsl: (json['pressure_msl'] as num?)?.toDouble(),
      surfacePressure: (json['surface_pressure'] as num?)?.toDouble(),
      windSpeed10m: (json['wind_speed_10m'] as num?)?.toDouble(),
      windDirection10m: (json['wind_direction_10m'] as num?)?.toDouble(),
      windGusts10m: (json['wind_gusts_10m'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CurrentWeatherToJson(
  CurrentWeather instance,
) => <String, dynamic>{
  'time': const TimeConverter().toJson(instance.time),
  if (instance.interval case final value?) 'interval': value,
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
};
