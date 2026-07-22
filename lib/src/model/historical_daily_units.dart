import 'package:json_annotation/json_annotation.dart';

part 'historical_daily_units.g.dart';

/// Units of each series in [HistoricalDaily].
@JsonSerializable()
class HistoricalDailyUnits {
  const HistoricalDailyUnits({
    this.time,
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

  factory HistoricalDailyUnits.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDailyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'weather_code')
  final String? weatherCode;

  @JsonKey(name: 'temperature_2m_max')
  final String? temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final String? temperature2mMin;

  @JsonKey(name: 'apparent_temperature_max')
  final String? apparentTemperatureMax;

  @JsonKey(name: 'apparent_temperature_min')
  final String? apparentTemperatureMin;

  @JsonKey(name: 'precipitation_sum')
  final String? precipitationSum;

  @JsonKey(name: 'rain_sum')
  final String? rainSum;

  @JsonKey(name: 'snowfall_sum')
  final String? snowfallSum;

  @JsonKey(name: 'precipitation_hours')
  final String? precipitationHours;

  final String? sunrise;

  final String? sunset;

  @JsonKey(name: 'sunshine_duration')
  final String? sunshineDuration;

  @JsonKey(name: 'daylight_duration')
  final String? daylightDuration;

  @JsonKey(name: 'wind_speed_10m_max')
  final String? windSpeed10mMax;

  @JsonKey(name: 'wind_gusts_10m_max')
  final String? windGusts10mMax;

  @JsonKey(name: 'wind_direction_10m_dominant')
  final String? windDirection10mDominant;

  @JsonKey(name: 'shortwave_radiation_sum')
  final String? shortwaveRadiationSum;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final String? et0FaoEvapotranspiration;

  Map<String, dynamic> toJson() => _$HistoricalDailyUnitsToJson(this);
}
