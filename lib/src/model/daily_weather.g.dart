// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyWeather _$DailyWeatherFromJson(Map<String, dynamic> json) => DailyWeather(
  time: const TimeListConverter().fromJson(json['time'] as List),
  sunrise: const NullableTimeListConverter().fromJson(json['sunrise'] as List?),
  sunset: const NullableTimeListConverter().fromJson(json['sunset'] as List?),
  temperature2mMax:
      (json['temperature_2m_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  temperature2mMin:
      (json['temperature_2m_min'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  temperature2mMean:
      (json['temperature_2m_mean'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  apparentTemperatureMax:
      (json['apparent_temperature_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  apparentTemperatureMin:
      (json['apparent_temperature_min'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  apparentTemperatureMean:
      (json['apparent_temperature_mean'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationSum:
      (json['precipitation_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  rainSum:
      (json['rain_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  showersSum:
      (json['showers_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  snowfallSum:
      (json['snowfall_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationHours:
      (json['precipitation_hours'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationProbabilityMax:
      (json['precipitation_probability_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationProbabilityMin:
      (json['precipitation_probability_min'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationProbabilityMean:
      (json['precipitation_probability_mean'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  weatherCode:
      (json['weather_code'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
  sunshineDuration:
      (json['sunshine_duration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  daylightDuration:
      (json['daylight_duration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windSpeed10mMax:
      (json['wind_speed_10m_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windGusts10mMax:
      (json['wind_gusts_10m_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windDirection10mDominant:
      (json['wind_direction_10m_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  shortwaveRadiationSum:
      (json['shortwave_radiation_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  et0FaoEvapotranspiration:
      (json['et0_fao_evapotranspiration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  uvIndexMax:
      (json['uv_index_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  uvIndexClearSkyMax:
      (json['uv_index_clear_sky_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
);

Map<String, dynamic> _$DailyWeatherToJson(
  DailyWeather instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
  if (const NullableTimeListConverter().toJson(instance.sunrise)
      case final value?)
    'sunrise': value,
  if (const NullableTimeListConverter().toJson(instance.sunset)
      case final value?)
    'sunset': value,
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
};
