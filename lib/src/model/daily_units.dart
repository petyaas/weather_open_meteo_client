import 'package:json_annotation/json_annotation.dart';

part 'daily_units.g.dart';

/// Units of each series in [DailyWeather].
@JsonSerializable()
class DailyUnits {
  const DailyUnits({
    this.time,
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
    this.sunrise,
    this.sunset,
  });

  factory DailyUnits.fromJson(Map<String, dynamic> json) =>
      _$DailyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'temperature_2m_max')
  final String? temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final String? temperature2mMin;

  @JsonKey(name: 'temperature_2m_mean')
  final String? temperature2mMean;

  @JsonKey(name: 'apparent_temperature_max')
  final String? apparentTemperatureMax;

  @JsonKey(name: 'apparent_temperature_min')
  final String? apparentTemperatureMin;

  @JsonKey(name: 'apparent_temperature_mean')
  final String? apparentTemperatureMean;

  @JsonKey(name: 'precipitation_sum')
  final String? precipitationSum;

  @JsonKey(name: 'rain_sum')
  final String? rainSum;

  @JsonKey(name: 'showers_sum')
  final String? showersSum;

  @JsonKey(name: 'snowfall_sum')
  final String? snowfallSum;

  @JsonKey(name: 'precipitation_hours')
  final String? precipitationHours;

  @JsonKey(name: 'precipitation_probability_max')
  final String? precipitationProbabilityMax;

  @JsonKey(name: 'precipitation_probability_min')
  final String? precipitationProbabilityMin;

  @JsonKey(name: 'precipitation_probability_mean')
  final String? precipitationProbabilityMean;

  @JsonKey(name: 'weather_code')
  final String? weatherCode;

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

  @JsonKey(name: 'uv_index_max')
  final String? uvIndexMax;

  @JsonKey(name: 'uv_index_clear_sky_max')
  final String? uvIndexClearSkyMax;

  final String? sunrise;

  final String? sunset;

  Map<String, dynamic> toJson() => _$DailyUnitsToJson(this);
}
