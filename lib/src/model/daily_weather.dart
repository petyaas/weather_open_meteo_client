import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'daily_weather.g.dart';

/// Daily forecast series.
///
/// Only the variables requested via `daily:` are non-null; every series is
/// aligned with [time] and may itself contain nulls where a value is missing.
@JsonSerializable()
class DailyWeather {
  const DailyWeather({
    required this.time,
    this.sunrise,
    this.sunset,
    this.temperature2mMax,
    this.temperature2mMin,
    this.temperature2mMean,
    this.apparentTemperatureMax,
    this.apparentTemperatureMin,
    this.apparentTemperatureMean,
    this.precipitationSum,
    this.rainSum,
    this.showersSum,
    this.snowfallSum,
    this.precipitationHours,
    this.precipitationProbabilityMax,
    this.precipitationProbabilityMin,
    this.precipitationProbabilityMean,
    this.weatherCode,
    this.sunshineDuration,
    this.daylightDuration,
    this.windSpeed10mMax,
    this.windGusts10mMax,
    this.windDirection10mDominant,
    this.shortwaveRadiationSum,
    this.et0FaoEvapotranspiration,
    this.uvIndexMax,
    this.uvIndexClearSkyMax,
  });

  factory DailyWeather.fromJson(Map<String, dynamic> json) =>
      _$DailyWeatherFromJson(json);

  /// Days every other series in this class is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @NullableTimeListConverter()
  final List<DateTime?>? sunrise;

  @NullableTimeListConverter()
  final List<DateTime?>? sunset;

  @JsonKey(name: 'temperature_2m_max')
  final List<double?>? temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final List<double?>? temperature2mMin;

  @JsonKey(name: 'temperature_2m_mean')
  final List<double?>? temperature2mMean;

  @JsonKey(name: 'apparent_temperature_max')
  final List<double?>? apparentTemperatureMax;

  @JsonKey(name: 'apparent_temperature_min')
  final List<double?>? apparentTemperatureMin;

  @JsonKey(name: 'apparent_temperature_mean')
  final List<double?>? apparentTemperatureMean;

  @JsonKey(name: 'precipitation_sum')
  final List<double?>? precipitationSum;

  @JsonKey(name: 'rain_sum')
  final List<double?>? rainSum;

  @JsonKey(name: 'showers_sum')
  final List<double?>? showersSum;

  @JsonKey(name: 'snowfall_sum')
  final List<double?>? snowfallSum;

  @JsonKey(name: 'precipitation_hours')
  final List<double?>? precipitationHours;

  @JsonKey(name: 'precipitation_probability_max')
  final List<double?>? precipitationProbabilityMax;

  @JsonKey(name: 'precipitation_probability_min')
  final List<double?>? precipitationProbabilityMin;

  @JsonKey(name: 'precipitation_probability_mean')
  final List<double?>? precipitationProbabilityMean;

  @JsonKey(name: 'weather_code')
  final List<int?>? weatherCode;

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

  @JsonKey(name: 'uv_index_max')
  final List<double?>? uvIndexMax;

  @JsonKey(name: 'uv_index_clear_sky_max')
  final List<double?>? uvIndexClearSkyMax;

  Map<String, dynamic> toJson() => _$DailyWeatherToJson(this);
}
