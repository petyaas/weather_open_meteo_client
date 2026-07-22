// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyUnits _$DailyUnitsFromJson(Map<String, dynamic> json) => DailyUnits(
  time: json['time'] as String?,
  temperature2mMax: json['temperature_2m_max'] as String?,
  temperature2mMin: json['temperature_2m_min'] as String?,
  temperature2mMean: json['temperature_2m_mean'] as String?,
  apparentTemperatureMax: json['apparent_temperature_max'] as String?,
  apparentTemperatureMin: json['apparent_temperature_min'] as String?,
  apparentTemperatureMean: json['apparent_temperature_mean'] as String?,
  precipitationSum: json['precipitation_sum'] as String?,
  rainSum: json['rain_sum'] as String?,
  showersSum: json['showers_sum'] as String?,
  snowfallSum: json['snowfall_sum'] as String?,
  precipitationHours: json['precipitation_hours'] as String?,
  precipitationProbabilityMax: json['precipitation_probability_max'] as String?,
  precipitationProbabilityMin: json['precipitation_probability_min'] as String?,
  precipitationProbabilityMean:
      json['precipitation_probability_mean'] as String?,
  weatherCode: json['weather_code'] as String?,
  sunshineDuration: json['sunshine_duration'] as String?,
  daylightDuration: json['daylight_duration'] as String?,
  windSpeed10mMax: json['wind_speed_10m_max'] as String?,
  windGusts10mMax: json['wind_gusts_10m_max'] as String?,
  windDirection10mDominant: json['wind_direction_10m_dominant'] as String?,
  shortwaveRadiationSum: json['shortwave_radiation_sum'] as String?,
  et0FaoEvapotranspiration: json['et0_fao_evapotranspiration'] as String?,
  uvIndexMax: json['uv_index_max'] as String?,
  uvIndexClearSkyMax: json['uv_index_clear_sky_max'] as String?,
  sunrise: json['sunrise'] as String?,
  sunset: json['sunset'] as String?,
);

Map<String, dynamic> _$DailyUnitsToJson(DailyUnits instance) =>
    <String, dynamic>{
      'time': ?instance.time,
      'temperature_2m_max': ?instance.temperature2mMax,
      'temperature_2m_min': ?instance.temperature2mMin,
      'temperature_2m_mean': ?instance.temperature2mMean,
      'apparent_temperature_max': ?instance.apparentTemperatureMax,
      'apparent_temperature_min': ?instance.apparentTemperatureMin,
      'apparent_temperature_mean': ?instance.apparentTemperatureMean,
      'precipitation_sum': ?instance.precipitationSum,
      'rain_sum': ?instance.rainSum,
      'showers_sum': ?instance.showersSum,
      'snowfall_sum': ?instance.snowfallSum,
      'precipitation_hours': ?instance.precipitationHours,
      'precipitation_probability_max': ?instance.precipitationProbabilityMax,
      'precipitation_probability_min': ?instance.precipitationProbabilityMin,
      'precipitation_probability_mean': ?instance.precipitationProbabilityMean,
      'weather_code': ?instance.weatherCode,
      'sunshine_duration': ?instance.sunshineDuration,
      'daylight_duration': ?instance.daylightDuration,
      'wind_speed_10m_max': ?instance.windSpeed10mMax,
      'wind_gusts_10m_max': ?instance.windGusts10mMax,
      'wind_direction_10m_dominant': ?instance.windDirection10mDominant,
      'shortwave_radiation_sum': ?instance.shortwaveRadiationSum,
      'et0_fao_evapotranspiration': ?instance.et0FaoEvapotranspiration,
      'uv_index_max': ?instance.uvIndexMax,
      'uv_index_clear_sky_max': ?instance.uvIndexClearSkyMax,
      'sunrise': ?instance.sunrise,
      'sunset': ?instance.sunset,
    };
