// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyWeather _$DailyWeatherFromJson(Map<String, dynamic> json) => DailyWeather(
  time: const TimeListConverter().fromJson(json['time'] as List),
  sunrise: const NullableTimeListConverter().fromJson(json['sunrise'] as List?),
  sunset: const NullableTimeListConverter().fromJson(json['sunset'] as List?),
  temperature2mMax: (json['temperature_2m_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  temperature2mMin: (json['temperature_2m_min'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  temperature2mMean: (json['temperature_2m_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  apparentTemperatureMax: (json['apparent_temperature_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  apparentTemperatureMin: (json['apparent_temperature_min'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  apparentTemperatureMean: (json['apparent_temperature_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  precipitationSum: (json['precipitation_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  rainSum: (json['rain_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  showersSum: (json['showers_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  snowfallSum: (json['snowfall_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  precipitationHours: (json['precipitation_hours'] as List<dynamic>?)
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
  weatherCode: (json['weather_code'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toInt())
      .toList(),
  sunshineDuration: (json['sunshine_duration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  daylightDuration: (json['daylight_duration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed10mMax: (json['wind_speed_10m_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windGusts10mMax: (json['wind_gusts_10m_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection10mDominant:
      (json['wind_direction_10m_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  shortwaveRadiationSum: (json['shortwave_radiation_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  et0FaoEvapotranspiration:
      (json['et0_fao_evapotranspiration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  uvIndexMax: (json['uv_index_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  uvIndexClearSkyMax: (json['uv_index_clear_sky_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$DailyWeatherToJson(DailyWeather instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'sunrise': ?const NullableTimeListConverter().toJson(instance.sunrise),
      'sunset': ?const NullableTimeListConverter().toJson(instance.sunset),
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
    };
