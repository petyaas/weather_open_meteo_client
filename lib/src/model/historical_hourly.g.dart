// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalHourly _$HistoricalHourlyFromJson(
  Map<String, dynamic> json,
) => HistoricalHourly(
  time: const TimeListConverter().fromJson(json['time'] as List),
  temperature2m: (json['temperature_2m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  relativeHumidity2m: (json['relative_humidity_2m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  dewPoint2m: (json['dew_point_2m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  apparentTemperature: (json['apparent_temperature'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  pressureMsl: (json['pressure_msl'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  surfacePressure: (json['surface_pressure'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  precipitation: (json['precipitation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  rain: (json['rain'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  snowfall: (json['snowfall'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  cloudCover: (json['cloud_cover'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  cloudCoverLow: (json['cloud_cover_low'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  cloudCoverMid: (json['cloud_cover_mid'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  cloudCoverHigh: (json['cloud_cover_high'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  shortwaveRadiation: (json['shortwave_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  directRadiation: (json['direct_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  directNormalIrradiance: (json['direct_normal_irradiance'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  diffuseRadiation: (json['diffuse_radiation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  globalTiltedIrradiance: (json['global_tilted_irradiance'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  sunshineDuration: (json['sunshine_duration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed10m: (json['wind_speed_10m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed100m: (json['wind_speed_100m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection10m: (json['wind_direction_10m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection100m: (json['wind_direction_100m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windGusts10m: (json['wind_gusts_10m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  et0FaoEvapotranspiration:
      (json['et0_fao_evapotranspiration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  weatherCode: (json['weather_code'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toInt())
      .toList(),
  snowDepth: (json['snow_depth'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  vapourPressureDeficit: (json['vapour_pressure_deficit'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilTemperature0To7cm: (json['soil_temperature_0_to_7cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilTemperature7To28cm: (json['soil_temperature_7_to_28cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilTemperature28To100cm:
      (json['soil_temperature_28_to_100cm'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  soilTemperature100To255cm:
      (json['soil_temperature_100_to_255cm'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  soilMoisture0To7cm: (json['soil_moisture_0_to_7cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture7To28cm: (json['soil_moisture_7_to_28cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture28To100cm: (json['soil_moisture_28_to_100cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture100To255cm: (json['soil_moisture_100_to_255cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$HistoricalHourlyToJson(HistoricalHourly instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'temperature_2m': ?instance.temperature2m,
      'relative_humidity_2m': ?instance.relativeHumidity2m,
      'dew_point_2m': ?instance.dewPoint2m,
      'apparent_temperature': ?instance.apparentTemperature,
      'pressure_msl': ?instance.pressureMsl,
      'surface_pressure': ?instance.surfacePressure,
      'precipitation': ?instance.precipitation,
      'rain': ?instance.rain,
      'snowfall': ?instance.snowfall,
      'cloud_cover': ?instance.cloudCover,
      'cloud_cover_low': ?instance.cloudCoverLow,
      'cloud_cover_mid': ?instance.cloudCoverMid,
      'cloud_cover_high': ?instance.cloudCoverHigh,
      'shortwave_radiation': ?instance.shortwaveRadiation,
      'direct_radiation': ?instance.directRadiation,
      'direct_normal_irradiance': ?instance.directNormalIrradiance,
      'diffuse_radiation': ?instance.diffuseRadiation,
      'global_tilted_irradiance': ?instance.globalTiltedIrradiance,
      'sunshine_duration': ?instance.sunshineDuration,
      'wind_speed_10m': ?instance.windSpeed10m,
      'wind_speed_100m': ?instance.windSpeed100m,
      'wind_direction_10m': ?instance.windDirection10m,
      'wind_direction_100m': ?instance.windDirection100m,
      'wind_gusts_10m': ?instance.windGusts10m,
      'et0_fao_evapotranspiration': ?instance.et0FaoEvapotranspiration,
      'weather_code': ?instance.weatherCode,
      'snow_depth': ?instance.snowDepth,
      'vapour_pressure_deficit': ?instance.vapourPressureDeficit,
      'soil_temperature_0_to_7cm': ?instance.soilTemperature0To7cm,
      'soil_temperature_7_to_28cm': ?instance.soilTemperature7To28cm,
      'soil_temperature_28_to_100cm': ?instance.soilTemperature28To100cm,
      'soil_temperature_100_to_255cm': ?instance.soilTemperature100To255cm,
      'soil_moisture_0_to_7cm': ?instance.soilMoisture0To7cm,
      'soil_moisture_7_to_28cm': ?instance.soilMoisture7To28cm,
      'soil_moisture_28_to_100cm': ?instance.soilMoisture28To100cm,
      'soil_moisture_100_to_255cm': ?instance.soilMoisture100To255cm,
    };
