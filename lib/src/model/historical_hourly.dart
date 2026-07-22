import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'historical_hourly.g.dart';

/// Hourly reanalysis series.
@JsonSerializable()
class HistoricalHourly {
  const HistoricalHourly({
    required this.time,
    this.temperature2m,
    this.relativeHumidity2m,
    this.dewPoint2m,
    this.apparentTemperature,
    this.pressureMsl,
    this.surfacePressure,
    this.precipitation,
    this.rain,
    this.snowfall,
    this.cloudCover,
    this.cloudCoverLow,
    this.cloudCoverMid,
    this.cloudCoverHigh,
    this.shortwaveRadiation,
    this.directRadiation,
    this.directNormalIrradiance,
    this.diffuseRadiation,
    this.globalTiltedIrradiance,
    this.sunshineDuration,
    this.windSpeed10m,
    this.windSpeed100m,
    this.windDirection10m,
    this.windDirection100m,
    this.windGusts10m,
    this.et0FaoEvapotranspiration,
    this.weatherCode,
    this.snowDepth,
    this.vapourPressureDeficit,
    this.soilTemperature0To7cm,
    this.soilTemperature7To28cm,
    this.soilTemperature28To100cm,
    this.soilTemperature100To255cm,
    this.soilMoisture0To7cm,
    this.soilMoisture7To28cm,
    this.soilMoisture28To100cm,
    this.soilMoisture100To255cm,
  });

  factory HistoricalHourly.fromJson(Map<String, dynamic> json) =>
      _$HistoricalHourlyFromJson(json);

  /// Timestamps every other series here is indexed by.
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

  final List<double?>? precipitation;

  final List<double?>? rain;

  final List<double?>? snowfall;

  @JsonKey(name: 'cloud_cover')
  final List<double?>? cloudCover;

  @JsonKey(name: 'cloud_cover_low')
  final List<double?>? cloudCoverLow;

  @JsonKey(name: 'cloud_cover_mid')
  final List<double?>? cloudCoverMid;

  @JsonKey(name: 'cloud_cover_high')
  final List<double?>? cloudCoverHigh;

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

  @JsonKey(name: 'sunshine_duration')
  final List<double?>? sunshineDuration;

  @JsonKey(name: 'wind_speed_10m')
  final List<double?>? windSpeed10m;

  @JsonKey(name: 'wind_speed_100m')
  final List<double?>? windSpeed100m;

  @JsonKey(name: 'wind_direction_10m')
  final List<double?>? windDirection10m;

  @JsonKey(name: 'wind_direction_100m')
  final List<double?>? windDirection100m;

  @JsonKey(name: 'wind_gusts_10m')
  final List<double?>? windGusts10m;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final List<double?>? et0FaoEvapotranspiration;

  @JsonKey(name: 'weather_code')
  final List<int?>? weatherCode;

  @JsonKey(name: 'snow_depth')
  final List<double?>? snowDepth;

  @JsonKey(name: 'vapour_pressure_deficit')
  final List<double?>? vapourPressureDeficit;

  @JsonKey(name: 'soil_temperature_0_to_7cm')
  final List<double?>? soilTemperature0To7cm;

  @JsonKey(name: 'soil_temperature_7_to_28cm')
  final List<double?>? soilTemperature7To28cm;

  @JsonKey(name: 'soil_temperature_28_to_100cm')
  final List<double?>? soilTemperature28To100cm;

  @JsonKey(name: 'soil_temperature_100_to_255cm')
  final List<double?>? soilTemperature100To255cm;

  @JsonKey(name: 'soil_moisture_0_to_7cm')
  final List<double?>? soilMoisture0To7cm;

  @JsonKey(name: 'soil_moisture_7_to_28cm')
  final List<double?>? soilMoisture7To28cm;

  @JsonKey(name: 'soil_moisture_28_to_100cm')
  final List<double?>? soilMoisture28To100cm;

  @JsonKey(name: 'soil_moisture_100_to_255cm')
  final List<double?>? soilMoisture100To255cm;

  Map<String, dynamic> toJson() => _$HistoricalHourlyToJson(this);
}
