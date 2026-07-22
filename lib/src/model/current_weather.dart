import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'current_weather.g.dart';

/// Current conditions at the requested location.
///
/// Only the variables requested via `current:` are non-null.
@JsonSerializable()
class CurrentWeather {
  const CurrentWeather({
    required this.time,
    this.interval,
    this.temperature2m,
    this.relativeHumidity2m,
    this.apparentTemperature,
    this.isDay,
    this.precipitation,
    this.rain,
    this.showers,
    this.snowfall,
    this.weatherCode,
    this.cloudCover,
    this.pressureMsl,
    this.surfacePressure,
    this.windSpeed10m,
    this.windDirection10m,
    this.windGusts10m,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) =>
      _$CurrentWeatherFromJson(json);

  /// Timestamp these values were measured at.
  @TimeConverter()
  final DateTime time;

  /// Length of the averaging interval, in seconds.
  final int? interval;

  @JsonKey(name: 'temperature_2m')
  final double? temperature2m;

  @JsonKey(name: 'relative_humidity_2m')
  final double? relativeHumidity2m;

  @JsonKey(name: 'apparent_temperature')
  final double? apparentTemperature;

  @JsonKey(name: 'is_day')
  final int? isDay;

  final double? precipitation;

  final double? rain;

  final double? showers;

  final double? snowfall;

  @JsonKey(name: 'weather_code')
  final int? weatherCode;

  @JsonKey(name: 'cloud_cover')
  final double? cloudCover;

  @JsonKey(name: 'pressure_msl')
  final double? pressureMsl;

  @JsonKey(name: 'surface_pressure')
  final double? surfacePressure;

  @JsonKey(name: 'wind_speed_10m')
  final double? windSpeed10m;

  @JsonKey(name: 'wind_direction_10m')
  final double? windDirection10m;

  @JsonKey(name: 'wind_gusts_10m')
  final double? windGusts10m;

  Map<String, dynamic> toJson() => _$CurrentWeatherToJson(this);
}
