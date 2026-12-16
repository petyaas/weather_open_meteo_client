import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'minutely15_weather.g.dart';

/// 15-minutely forecast series.
///
/// Only the variables requested via `minutely15:` are non-null; every series
/// is aligned with [time] and may itself contain nulls where a value is
/// missing.
@JsonSerializable()
class Minutely15Weather {
  const Minutely15Weather({
    required this.time,
    this.temperature2m,
    this.relativeHumidity2m,
    this.dewPoint2m,
    this.apparentTemperature,
    this.precipitation,
    this.rain,
    this.snowfall,
    this.snowfallHeight,
    this.freezingLevelHeight,
    this.sunshineDuration,
    this.weatherCode,
    this.windSpeed10m,
    this.windSpeed80m,
    this.windDirection10m,
    this.windDirection80m,
    this.windGusts10m,
    this.visibility,
    this.cape,
    this.lightningPotential,
    this.isDay,
    this.hail,
    this.shortwaveRadiation,
    this.directRadiation,
    this.diffuseRadiation,
    this.directNormalIrradiance,
    this.globalTiltedIrradiance,
    this.shortwaveRadiationInstant,
    this.directRadiationInstant,
    this.diffuseRadiationInstant,
    this.directNormalIrradianceInstant,
    this.globalTiltedIrradianceInstant,
  });

  factory Minutely15Weather.fromJson(Map<String, dynamic> json) =>
      _$Minutely15WeatherFromJson(json);

  /// Timestamps every other series in this class is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'temperature_2m')
  final List<double?>? temperature2m;

  @JsonKey(name: 'relative_humidity_2m')
  final List<double?>? relativeHumidity2m;

  @JsonKey(name: 'dew_point_2m')
  final List<double?>? dewPoint2m;

  @JsonKey(name: 'apparent_temperature')
  final List<double?>? apparentTemperature;

  final List<double?>? precipitation;

  final List<double?>? rain;

  final List<double?>? snowfall;

  @JsonKey(name: 'snowfall_height')
  final List<double?>? snowfallHeight;

  @JsonKey(name: 'freezing_level_height')
  final List<double?>? freezingLevelHeight;

  @JsonKey(name: 'sunshine_duration')
  final List<double?>? sunshineDuration;

  @JsonKey(name: 'weather_code')
  final List<int?>? weatherCode;

  @JsonKey(name: 'wind_speed_10m')
  final List<double?>? windSpeed10m;

  @JsonKey(name: 'wind_speed_80m')
  final List<double?>? windSpeed80m;

  @JsonKey(name: 'wind_direction_10m')
  final List<double?>? windDirection10m;

  @JsonKey(name: 'wind_direction_80m')
  final List<double?>? windDirection80m;

  @JsonKey(name: 'wind_gusts_10m')
  final List<double?>? windGusts10m;

  final List<double?>? visibility;

  final List<double?>? cape;

  @JsonKey(name: 'lightning_potential')
  final List<double?>? lightningPotential;

  @JsonKey(name: 'is_day')
  final List<int?>? isDay;

  final List<double?>? hail;

  @JsonKey(name: 'shortwave_radiation')
  final List<double?>? shortwaveRadiation;

  @JsonKey(name: 'direct_radiation')
  final List<double?>? directRadiation;

  @JsonKey(name: 'diffuse_radiation')
  final List<double?>? diffuseRadiation;

  @JsonKey(name: 'direct_normal_irradiance')
  final List<double?>? directNormalIrradiance;

  @JsonKey(name: 'global_tilted_irradiance')
  final List<double?>? globalTiltedIrradiance;

  @JsonKey(name: 'shortwave_radiation_instant')
  final List<double?>? shortwaveRadiationInstant;

  @JsonKey(name: 'direct_radiation_instant')
  final List<double?>? directRadiationInstant;

  @JsonKey(name: 'diffuse_radiation_instant')
  final List<double?>? diffuseRadiationInstant;

  @JsonKey(name: 'direct_normal_irradiance_instant')
  final List<double?>? directNormalIrradianceInstant;

  @JsonKey(name: 'global_tilted_irradiance_instant')
  final List<double?>? globalTiltedIrradianceInstant;

  Map<String, dynamic> toJson() => _$Minutely15WeatherToJson(this);
}
