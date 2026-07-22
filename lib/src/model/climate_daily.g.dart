// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'climate_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClimateDaily _$ClimateDailyFromJson(Map<String, dynamic> json) => ClimateDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  temperature2mMax: (json['temperature_2m_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  temperature2mMin: (json['temperature_2m_min'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  temperature2mMean: (json['temperature_2m_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  cloudCoverMean: (json['cloud_cover_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  relativeHumidity2mMax: (json['relative_humidity_2m_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  relativeHumidity2mMin: (json['relative_humidity_2m_min'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  relativeHumidity2mMean: (json['relative_humidity_2m_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture0To10cmMean:
      (json['soil_moisture_0_to_10cm_mean'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationSum: (json['precipitation_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  rainSum: (json['rain_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  snowfallSum: (json['snowfall_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed10mMean: (json['wind_speed_10m_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed10mMax: (json['wind_speed_10m_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  pressureMslMean: (json['pressure_msl_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  shortwaveRadiationSum: (json['shortwave_radiation_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$ClimateDailyToJson(ClimateDaily instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'temperature_2m_max': ?instance.temperature2mMax,
      'temperature_2m_min': ?instance.temperature2mMin,
      'temperature_2m_mean': ?instance.temperature2mMean,
      'cloud_cover_mean': ?instance.cloudCoverMean,
      'relative_humidity_2m_max': ?instance.relativeHumidity2mMax,
      'relative_humidity_2m_min': ?instance.relativeHumidity2mMin,
      'relative_humidity_2m_mean': ?instance.relativeHumidity2mMean,
      'soil_moisture_0_to_10cm_mean': ?instance.soilMoisture0To10cmMean,
      'precipitation_sum': ?instance.precipitationSum,
      'rain_sum': ?instance.rainSum,
      'snowfall_sum': ?instance.snowfallSum,
      'wind_speed_10m_mean': ?instance.windSpeed10mMean,
      'wind_speed_10m_max': ?instance.windSpeed10mMax,
      'pressure_msl_mean': ?instance.pressureMslMean,
      'shortwave_radiation_sum': ?instance.shortwaveRadiationSum,
    };
