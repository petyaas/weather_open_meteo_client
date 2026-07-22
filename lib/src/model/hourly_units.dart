import 'package:json_annotation/json_annotation.dart';

part 'hourly_units.g.dart';

/// Units of each series in [HourlyWeather].
@JsonSerializable()
class HourlyUnits {
  const HourlyUnits({
    this.time,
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

  factory HourlyUnits.fromJson(Map<String, dynamic> json) =>
      _$HourlyUnitsFromJson(json);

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

  @JsonKey(name: 'cloud_cover')
  final String? cloudCover;

  @JsonKey(name: 'cloud_cover_low')
  final String? cloudCoverLow;

  @JsonKey(name: 'cloud_cover_mid')
  final String? cloudCoverMid;

  @JsonKey(name: 'cloud_cover_high')
  final String? cloudCoverHigh;

  @JsonKey(name: 'wind_speed_10m')
  final String? windSpeed10m;

  @JsonKey(name: 'wind_speed_80m')
  final String? windSpeed80m;

  @JsonKey(name: 'wind_speed_120m')
  final String? windSpeed120m;

  @JsonKey(name: 'wind_speed_180m')
  final String? windSpeed180m;

  @JsonKey(name: 'wind_direction_10m')
  final String? windDirection10m;

  @JsonKey(name: 'wind_direction_80m')
  final String? windDirection80m;

  @JsonKey(name: 'wind_direction_120m')
  final String? windDirection120m;

  @JsonKey(name: 'wind_direction_180m')
  final String? windDirection180m;

  @JsonKey(name: 'wind_gusts_10m')
  final String? windGusts10m;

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

  @JsonKey(name: 'vapour_pressure_deficit')
  final String? vapourPressureDeficit;

  final String? cape;

  final String? evapotranspiration;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final String? et0FaoEvapotranspiration;

  final String? precipitation;

  @JsonKey(name: 'precipitation_probability')
  final String? precipitationProbability;

  final String? snowfall;

  final String? rain;

  final String? showers;

  @JsonKey(name: 'weather_code')
  final String? weatherCode;

  @JsonKey(name: 'snow_depth')
  final String? snowDepth;

  @JsonKey(name: 'freezing_level_height')
  final String? freezingLevelHeight;

  final String? visibility;

  @JsonKey(name: 'is_day')
  final String? isDay;

  @JsonKey(name: 'soil_temperature_0cm')
  final String? soilTemperature0cm;

  @JsonKey(name: 'soil_temperature_6cm')
  final String? soilTemperature6cm;

  @JsonKey(name: 'soil_temperature_18cm')
  final String? soilTemperature18cm;

  @JsonKey(name: 'soil_temperature_54cm')
  final String? soilTemperature54cm;

  @JsonKey(name: 'soil_moisture_0_to_1cm')
  final String? soilMoisture0To1cm;

  @JsonKey(name: 'soil_moisture_1_to_3cm')
  final String? soilMoisture1To3cm;

  @JsonKey(name: 'soil_moisture_3_to_9cm')
  final String? soilMoisture3To9cm;

  @JsonKey(name: 'soil_moisture_9_to_27cm')
  final String? soilMoisture9To27cm;

  @JsonKey(name: 'soil_moisture_27_to_81cm')
  final String? soilMoisture27To81cm;

  Map<String, dynamic> toJson() => _$HourlyUnitsToJson(this);
}
