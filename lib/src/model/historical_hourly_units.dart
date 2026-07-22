import 'package:json_annotation/json_annotation.dart';

part 'historical_hourly_units.g.dart';

/// Units of each series in [HistoricalHourly].
@JsonSerializable()
class HistoricalHourlyUnits {
  const HistoricalHourlyUnits({
    this.time,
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

  factory HistoricalHourlyUnits.fromJson(Map<String, dynamic> json) =>
      _$HistoricalHourlyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'temperature_2m')
  final String? temperature2m;

  @JsonKey(name: 'relative_humidity_2m')
  final String? relativeHumidity2m;

  @JsonKey(name: 'dew_point_2m')
  final String? dewPoint2m;

  @JsonKey(name: 'apparent_temperature')
  final String? apparentTemperature;

  @JsonKey(name: 'pressure_msl')
  final String? pressureMsl;

  @JsonKey(name: 'surface_pressure')
  final String? surfacePressure;

  final String? precipitation;

  final String? rain;

  final String? snowfall;

  @JsonKey(name: 'cloud_cover')
  final String? cloudCover;

  @JsonKey(name: 'cloud_cover_low')
  final String? cloudCoverLow;

  @JsonKey(name: 'cloud_cover_mid')
  final String? cloudCoverMid;

  @JsonKey(name: 'cloud_cover_high')
  final String? cloudCoverHigh;

  @JsonKey(name: 'shortwave_radiation')
  final String? shortwaveRadiation;

  @JsonKey(name: 'direct_radiation')
  final String? directRadiation;

  @JsonKey(name: 'direct_normal_irradiance')
  final String? directNormalIrradiance;

  @JsonKey(name: 'diffuse_radiation')
  final String? diffuseRadiation;

  @JsonKey(name: 'global_tilted_irradiance')
  final String? globalTiltedIrradiance;

  @JsonKey(name: 'sunshine_duration')
  final String? sunshineDuration;

  @JsonKey(name: 'wind_speed_10m')
  final String? windSpeed10m;

  @JsonKey(name: 'wind_speed_100m')
  final String? windSpeed100m;

  @JsonKey(name: 'wind_direction_10m')
  final String? windDirection10m;

  @JsonKey(name: 'wind_direction_100m')
  final String? windDirection100m;

  @JsonKey(name: 'wind_gusts_10m')
  final String? windGusts10m;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final String? et0FaoEvapotranspiration;

  @JsonKey(name: 'weather_code')
  final String? weatherCode;

  @JsonKey(name: 'snow_depth')
  final String? snowDepth;

  @JsonKey(name: 'vapour_pressure_deficit')
  final String? vapourPressureDeficit;

  @JsonKey(name: 'soil_temperature_0_to_7cm')
  final String? soilTemperature0To7cm;

  @JsonKey(name: 'soil_temperature_7_to_28cm')
  final String? soilTemperature7To28cm;

  @JsonKey(name: 'soil_temperature_28_to_100cm')
  final String? soilTemperature28To100cm;

  @JsonKey(name: 'soil_temperature_100_to_255cm')
  final String? soilTemperature100To255cm;

  @JsonKey(name: 'soil_moisture_0_to_7cm')
  final String? soilMoisture0To7cm;

  @JsonKey(name: 'soil_moisture_7_to_28cm')
  final String? soilMoisture7To28cm;

  @JsonKey(name: 'soil_moisture_28_to_100cm')
  final String? soilMoisture28To100cm;

  @JsonKey(name: 'soil_moisture_100_to_255cm')
  final String? soilMoisture100To255cm;

  Map<String, dynamic> toJson() => _$HistoricalHourlyUnitsToJson(this);
}
