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

Map<String, dynamic> _$DailyUnitsToJson(
  DailyUnits instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
  if (instance.temperature2mMax case final value?) 'temperature_2m_max': value,
  if (instance.temperature2mMin case final value?) 'temperature_2m_min': value,
  if (instance.temperature2mMean case final value?)
    'temperature_2m_mean': value,
  if (instance.apparentTemperatureMax case final value?)
    'apparent_temperature_max': value,
  if (instance.apparentTemperatureMin case final value?)
    'apparent_temperature_min': value,
  if (instance.apparentTemperatureMean case final value?)
    'apparent_temperature_mean': value,
  if (instance.precipitationSum case final value?) 'precipitation_sum': value,
  if (instance.rainSum case final value?) 'rain_sum': value,
  if (instance.showersSum case final value?) 'showers_sum': value,
  if (instance.snowfallSum case final value?) 'snowfall_sum': value,
  if (instance.precipitationHours case final value?)
    'precipitation_hours': value,
  if (instance.precipitationProbabilityMax case final value?)
    'precipitation_probability_max': value,
  if (instance.precipitationProbabilityMin case final value?)
    'precipitation_probability_min': value,
  if (instance.precipitationProbabilityMean case final value?)
    'precipitation_probability_mean': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
  if (instance.daylightDuration case final value?) 'daylight_duration': value,
  if (instance.windSpeed10mMax case final value?) 'wind_speed_10m_max': value,
  if (instance.windGusts10mMax case final value?) 'wind_gusts_10m_max': value,
  if (instance.windDirection10mDominant case final value?)
    'wind_direction_10m_dominant': value,
  if (instance.shortwaveRadiationSum case final value?)
    'shortwave_radiation_sum': value,
  if (instance.et0FaoEvapotranspiration case final value?)
    'et0_fao_evapotranspiration': value,
  if (instance.uvIndexMax case final value?) 'uv_index_max': value,
  if (instance.uvIndexClearSkyMax case final value?)
    'uv_index_clear_sky_max': value,
  if (instance.sunrise case final value?) 'sunrise': value,
  if (instance.sunset case final value?) 'sunset': value,
};
