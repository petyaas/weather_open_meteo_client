import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'historical_daily.g.dart';

/// Daily reanalysis aggregations.
@JsonSerializable()
class HistoricalDaily {
  const HistoricalDaily({
    required this.time,
    this.weatherCode,
    this.temperature2mMax,
    this.temperature2mMin,
    this.apparentTemperatureMax,
    this.apparentTemperatureMin,
    this.precipitationSum,
    this.rainSum,
    this.snowfallSum,
    this.precipitationHours,
    this.sunrise,
    this.sunset,
    this.sunshineDuration,
    this.daylightDuration,
    this.windSpeed10mMax,
    this.windGusts10mMax,
    this.windDirection10mDominant,
    this.shortwaveRadiationSum,
    this.et0FaoEvapotranspiration,
  });

  factory HistoricalDaily.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDailyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'weather_code')
  final List<int?>? weatherCode;

  @JsonKey(name: 'temperature_2m_max')
  final List<double?>? temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final List<double?>? temperature2mMin;

  @JsonKey(name: 'apparent_temperature_max')
  final List<double?>? apparentTemperatureMax;

  @JsonKey(name: 'apparent_temperature_min')
  final List<double?>? apparentTemperatureMin;

  @JsonKey(name: 'precipitation_sum')
  final List<double?>? precipitationSum;

  @JsonKey(name: 'rain_sum')
  final List<double?>? rainSum;

  @JsonKey(name: 'snowfall_sum')
  final List<double?>? snowfallSum;

  @JsonKey(name: 'precipitation_hours')
  final List<double?>? precipitationHours;

  @NullableTimeListConverter()
  final List<DateTime?>? sunrise;

  @NullableTimeListConverter()
  final List<DateTime?>? sunset;

  @JsonKey(name: 'sunshine_duration')
  final List<double?>? sunshineDuration;

  @JsonKey(name: 'daylight_duration')
  final List<double?>? daylightDuration;

  @JsonKey(name: 'wind_speed_10m_max')
  final List<double?>? windSpeed10mMax;

  @JsonKey(name: 'wind_gusts_10m_max')
  final List<double?>? windGusts10mMax;

  @JsonKey(name: 'wind_direction_10m_dominant')
  final List<double?>? windDirection10mDominant;

  @JsonKey(name: 'shortwave_radiation_sum')
  final List<double?>? shortwaveRadiationSum;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final List<double?>? et0FaoEvapotranspiration;

  Map<String, dynamic> toJson() => _$HistoricalDailyToJson(this);
}
