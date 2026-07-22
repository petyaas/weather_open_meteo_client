import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'hourly_weather.g.dart';

/// Hourly forecast series.
///
/// Only the variables requested via `hourly:` are non-null; every series is
/// aligned with [time] and may itself contain nulls where a value is missing.
@JsonSerializable()
class HourlyWeather {
  const HourlyWeather({
    required this.time,
    this.temperature2m,
    this.relativeHumidity2m,
    this.dewPoint2m,
    this.apparentTemperature,
    this.pressureMsl,
    this.surfacePressure,
    this.cloudCover,
    this.cloudCoverLow,
    this.cloudCoverMid,
    this.cloudCoverHigh,
    this.windSpeed10m,
    this.windSpeed80m,
    this.windSpeed120m,
    this.windSpeed180m,
    this.windDirection10m,
    this.windDirection80m,
    this.windDirection120m,
    this.windDirection180m,
    this.windGusts10m,
    this.shortwaveRadiation,
    this.directRadiation,
    this.directNormalIrradiance,
    this.diffuseRadiation,
    this.globalTiltedIrradiance,
    this.vapourPressureDeficit,
    this.cape,
    this.evapotranspiration,
    this.et0FaoEvapotranspiration,
    this.precipitation,
    this.precipitationProbability,
    this.snowfall,
    this.rain,
    this.showers,
    this.weatherCode,
    this.snowDepth,
    this.freezingLevelHeight,
    this.visibility,
    this.isDay,
    this.soilTemperature0cm,
    this.soilTemperature6cm,
    this.soilTemperature18cm,
    this.soilTemperature54cm,
    this.soilMoisture0To1cm,
    this.soilMoisture1To3cm,
    this.soilMoisture3To9cm,
    this.soilMoisture9To27cm,
    this.soilMoisture27To81cm,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) =>
      _$HourlyWeatherFromJson(json);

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

  @JsonKey(name: 'pressure_msl')
  final List<double?>? pressureMsl;

  @JsonKey(name: 'surface_pressure')
  final List<double?>? surfacePressure;

  @JsonKey(name: 'cloud_cover')
  final List<double?>? cloudCover;

  @JsonKey(name: 'cloud_cover_low')
  final List<double?>? cloudCoverLow;

  @JsonKey(name: 'cloud_cover_mid')
  final List<double?>? cloudCoverMid;

  @JsonKey(name: 'cloud_cover_high')
  final List<double?>? cloudCoverHigh;

  @JsonKey(name: 'wind_speed_10m')
  final List<double?>? windSpeed10m;

  @JsonKey(name: 'wind_speed_80m')
  final List<double?>? windSpeed80m;

  @JsonKey(name: 'wind_speed_120m')
  final List<double?>? windSpeed120m;

  @JsonKey(name: 'wind_speed_180m')
  final List<double?>? windSpeed180m;

  @JsonKey(name: 'wind_direction_10m')
  final List<double?>? windDirection10m;

  @JsonKey(name: 'wind_direction_80m')
  final List<double?>? windDirection80m;

  @JsonKey(name: 'wind_direction_120m')
  final List<double?>? windDirection120m;

  @JsonKey(name: 'wind_direction_180m')
  final List<double?>? windDirection180m;

  @JsonKey(name: 'wind_gusts_10m')
  final List<double?>? windGusts10m;

  @JsonKey(name: 'shortwave_radiation')
  final List<double?>? shortwaveRadiation;

  @JsonKey(name: 'direct_radiation')
  final List<double?>? directRadiation;

  @JsonKey(name: 'direct_normal_irradiance')
  final List<double?>? directNormalIrradiance;

  @JsonKey(name: 'diffuse_radiation')
  final List<double?>? diffuseRadiation;

  @JsonKey(name: 'global_tilted_irradiance')
  final List<double?>? globalTiltedIrradiance;

  @JsonKey(name: 'vapour_pressure_deficit')
  final List<double?>? vapourPressureDeficit;

  final List<double?>? cape;

  final List<double?>? evapotranspiration;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final List<double?>? et0FaoEvapotranspiration;

  final List<double?>? precipitation;

  @JsonKey(name: 'precipitation_probability')
  final List<double?>? precipitationProbability;

  final List<double?>? snowfall;

  final List<double?>? rain;

  final List<double?>? showers;

  @JsonKey(name: 'weather_code')
  final List<int?>? weatherCode;

  @JsonKey(name: 'snow_depth')
  final List<double?>? snowDepth;

  @JsonKey(name: 'freezing_level_height')
  final List<double?>? freezingLevelHeight;

  final List<double?>? visibility;

  @JsonKey(name: 'is_day')
  final List<int?>? isDay;

  @JsonKey(name: 'soil_temperature_0cm')
  final List<double?>? soilTemperature0cm;

  @JsonKey(name: 'soil_temperature_6cm')
  final List<double?>? soilTemperature6cm;

  @JsonKey(name: 'soil_temperature_18cm')
  final List<double?>? soilTemperature18cm;

  @JsonKey(name: 'soil_temperature_54cm')
  final List<double?>? soilTemperature54cm;

  @JsonKey(name: 'soil_moisture_0_to_1cm')
  final List<double?>? soilMoisture0To1cm;

  @JsonKey(name: 'soil_moisture_1_to_3cm')
  final List<double?>? soilMoisture1To3cm;

  @JsonKey(name: 'soil_moisture_3_to_9cm')
  final List<double?>? soilMoisture3To9cm;

  @JsonKey(name: 'soil_moisture_9_to_27cm')
  final List<double?>? soilMoisture9To27cm;

  @JsonKey(name: 'soil_moisture_27_to_81cm')
  final List<double?>? soilMoisture27To81cm;

  Map<String, dynamic> toJson() => _$HourlyWeatherToJson(this);
}
