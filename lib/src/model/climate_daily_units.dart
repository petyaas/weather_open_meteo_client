import 'package:json_annotation/json_annotation.dart';

part 'climate_daily_units.g.dart';

/// Units of each series in [ClimateDaily].
@JsonSerializable()
class ClimateDailyUnits {
  const ClimateDailyUnits({
    this.time,
    this.temperature2mMax,
    this.temperature2mMin,
    this.temperature2mMean,
    this.cloudCoverMean,
    this.relativeHumidity2mMax,
    this.relativeHumidity2mMin,
    this.relativeHumidity2mMean,
    this.soilMoisture0To10cmMean,
    this.precipitationSum,
    this.rainSum,
    this.snowfallSum,
    this.windSpeed10mMean,
    this.windSpeed10mMax,
    this.pressureMslMean,
    this.shortwaveRadiationSum,
  });

  factory ClimateDailyUnits.fromJson(Map<String, dynamic> json) =>
      _$ClimateDailyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'temperature_2m_max')
  final String? temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final String? temperature2mMin;

  @JsonKey(name: 'temperature_2m_mean')
  final String? temperature2mMean;

  @JsonKey(name: 'cloud_cover_mean')
  final String? cloudCoverMean;

  @JsonKey(name: 'relative_humidity_2m_max')
  final String? relativeHumidity2mMax;

  @JsonKey(name: 'relative_humidity_2m_min')
  final String? relativeHumidity2mMin;

  @JsonKey(name: 'relative_humidity_2m_mean')
  final String? relativeHumidity2mMean;

  @JsonKey(name: 'soil_moisture_0_to_10cm_mean')
  final String? soilMoisture0To10cmMean;

  @JsonKey(name: 'precipitation_sum')
  final String? precipitationSum;

  @JsonKey(name: 'rain_sum')
  final String? rainSum;

  @JsonKey(name: 'snowfall_sum')
  final String? snowfallSum;

  @JsonKey(name: 'wind_speed_10m_mean')
  final String? windSpeed10mMean;

  @JsonKey(name: 'wind_speed_10m_max')
  final String? windSpeed10mMax;

  @JsonKey(name: 'pressure_msl_mean')
  final String? pressureMslMean;

  @JsonKey(name: 'shortwave_radiation_sum')
  final String? shortwaveRadiationSum;

  Map<String, dynamic> toJson() => _$ClimateDailyUnitsToJson(this);
}
