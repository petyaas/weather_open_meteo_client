import 'package:json_annotation/json_annotation.dart';

part 'current_units.g.dart';

/// Units of each value in [CurrentWeather].
@JsonSerializable()
class CurrentUnits {
  const CurrentUnits({
    this.time,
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
    this.interval,
  });

  factory CurrentUnits.fromJson(Map<String, dynamic> json) =>
      _$CurrentUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'temperature_2m')
  final String? temperature2m;

  @JsonKey(name: 'relative_humidity_2m')
  final String? relativeHumidity2m;

  @JsonKey(name: 'apparent_temperature')
  final String? apparentTemperature;

  @JsonKey(name: 'is_day')
  final String? isDay;

  final String? precipitation;

  final String? rain;

  final String? showers;

  final String? snowfall;

  @JsonKey(name: 'weather_code')
  final String? weatherCode;

  @JsonKey(name: 'cloud_cover')
  final String? cloudCover;

  @JsonKey(name: 'pressure_msl')
  final String? pressureMsl;

  @JsonKey(name: 'surface_pressure')
  final String? surfacePressure;

  @JsonKey(name: 'wind_speed_10m')
  final String? windSpeed10m;

  @JsonKey(name: 'wind_direction_10m')
  final String? windDirection10m;

  @JsonKey(name: 'wind_gusts_10m')
  final String? windGusts10m;

  final String? interval;

  Map<String, dynamic> toJson() => _$CurrentUnitsToJson(this);
}
