import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'climate_daily.g.dart';

/// Daily climate projection series.
@JsonSerializable()
class ClimateDaily {
  const ClimateDaily({
    required this.time,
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

  factory ClimateDaily.fromJson(Map<String, dynamic> json) =>
      _$ClimateDailyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'temperature_2m_max')
  final List<double?>? temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final List<double?>? temperature2mMin;

  @JsonKey(name: 'temperature_2m_mean')
  final List<double?>? temperature2mMean;

  @JsonKey(name: 'cloud_cover_mean')
  final List<double?>? cloudCoverMean;

  @JsonKey(name: 'relative_humidity_2m_max')
  final List<double?>? relativeHumidity2mMax;

  @JsonKey(name: 'relative_humidity_2m_min')
  final List<double?>? relativeHumidity2mMin;

  @JsonKey(name: 'relative_humidity_2m_mean')
  final List<double?>? relativeHumidity2mMean;

  @JsonKey(name: 'soil_moisture_0_to_10cm_mean')
  final List<double?>? soilMoisture0To10cmMean;

  @JsonKey(name: 'precipitation_sum')
  final List<double?>? precipitationSum;

  @JsonKey(name: 'rain_sum')
  final List<double?>? rainSum;

  @JsonKey(name: 'snowfall_sum')
  final List<double?>? snowfallSum;

  @JsonKey(name: 'wind_speed_10m_mean')
  final List<double?>? windSpeed10mMean;

  @JsonKey(name: 'wind_speed_10m_max')
  final List<double?>? windSpeed10mMax;

  @JsonKey(name: 'pressure_msl_mean')
  final List<double?>? pressureMslMean;

  @JsonKey(name: 'shortwave_radiation_sum')
  final List<double?>? shortwaveRadiationSum;

  Map<String, dynamic> toJson() => _$ClimateDailyToJson(this);
}
