// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalHourly _$HistoricalHourlyFromJson(Map<String, dynamic> json) =>
    HistoricalHourly(
      time: const TimeListConverter().fromJson(json['time'] as List),
      temperature2m:
          (json['temperature_2m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      relativeHumidity2m:
          (json['relative_humidity_2m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      dewPoint2m:
          (json['dew_point_2m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      apparentTemperature:
          (json['apparent_temperature'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      pressureMsl:
          (json['pressure_msl'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      surfacePressure:
          (json['surface_pressure'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      precipitation:
          (json['precipitation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      rain:
          (json['rain'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      snowfall:
          (json['snowfall'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      cloudCover:
          (json['cloud_cover'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      cloudCoverLow:
          (json['cloud_cover_low'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      cloudCoverMid:
          (json['cloud_cover_mid'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      cloudCoverHigh:
          (json['cloud_cover_high'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      shortwaveRadiation:
          (json['shortwave_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directRadiation:
          (json['direct_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      directNormalIrradiance:
          (json['direct_normal_irradiance'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      diffuseRadiation:
          (json['diffuse_radiation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      globalTiltedIrradiance:
          (json['global_tilted_irradiance'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      sunshineDuration:
          (json['sunshine_duration'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windSpeed10m:
          (json['wind_speed_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windSpeed100m:
          (json['wind_speed_100m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection10m:
          (json['wind_direction_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection100m:
          (json['wind_direction_100m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windGusts10m:
          (json['wind_gusts_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      et0FaoEvapotranspiration:
          (json['et0_fao_evapotranspiration'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      weatherCode:
          (json['weather_code'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      snowDepth:
          (json['snow_depth'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      vapourPressureDeficit:
          (json['vapour_pressure_deficit'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilTemperature0To7cm:
          (json['soil_temperature_0_to_7cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilTemperature7To28cm:
          (json['soil_temperature_7_to_28cm'] as List<dynamic>?)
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
      soilMoisture0To7cm:
          (json['soil_moisture_0_to_7cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture7To28cm:
          (json['soil_moisture_7_to_28cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture28To100cm:
          (json['soil_moisture_28_to_100cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture100To255cm:
          (json['soil_moisture_100_to_255cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
    );

Map<String, dynamic> _$HistoricalHourlyToJson(
  HistoricalHourly instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
  if (instance.temperature2m case final value?) 'temperature_2m': value,
  if (instance.relativeHumidity2m case final value?)
    'relative_humidity_2m': value,
  if (instance.dewPoint2m case final value?) 'dew_point_2m': value,
  if (instance.apparentTemperature case final value?)
    'apparent_temperature': value,
  if (instance.pressureMsl case final value?) 'pressure_msl': value,
  if (instance.surfacePressure case final value?) 'surface_pressure': value,
  if (instance.precipitation case final value?) 'precipitation': value,
  if (instance.rain case final value?) 'rain': value,
  if (instance.snowfall case final value?) 'snowfall': value,
  if (instance.cloudCover case final value?) 'cloud_cover': value,
  if (instance.cloudCoverLow case final value?) 'cloud_cover_low': value,
  if (instance.cloudCoverMid case final value?) 'cloud_cover_mid': value,
  if (instance.cloudCoverHigh case final value?) 'cloud_cover_high': value,
  if (instance.shortwaveRadiation case final value?)
    'shortwave_radiation': value,
  if (instance.directRadiation case final value?) 'direct_radiation': value,
  if (instance.directNormalIrradiance case final value?)
    'direct_normal_irradiance': value,
  if (instance.diffuseRadiation case final value?) 'diffuse_radiation': value,
  if (instance.globalTiltedIrradiance case final value?)
    'global_tilted_irradiance': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
  if (instance.windSpeed10m case final value?) 'wind_speed_10m': value,
  if (instance.windSpeed100m case final value?) 'wind_speed_100m': value,
  if (instance.windDirection10m case final value?) 'wind_direction_10m': value,
  if (instance.windDirection100m case final value?)
    'wind_direction_100m': value,
  if (instance.windGusts10m case final value?) 'wind_gusts_10m': value,
  if (instance.et0FaoEvapotranspiration case final value?)
    'et0_fao_evapotranspiration': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.snowDepth case final value?) 'snow_depth': value,
  if (instance.vapourPressureDeficit case final value?)
    'vapour_pressure_deficit': value,
  if (instance.soilTemperature0To7cm case final value?)
    'soil_temperature_0_to_7cm': value,
  if (instance.soilTemperature7To28cm case final value?)
    'soil_temperature_7_to_28cm': value,
  if (instance.soilTemperature28To100cm case final value?)
    'soil_temperature_28_to_100cm': value,
  if (instance.soilTemperature100To255cm case final value?)
    'soil_temperature_100_to_255cm': value,
  if (instance.soilMoisture0To7cm case final value?)
    'soil_moisture_0_to_7cm': value,
  if (instance.soilMoisture7To28cm case final value?)
    'soil_moisture_7_to_28cm': value,
  if (instance.soilMoisture28To100cm case final value?)
    'soil_moisture_28_to_100cm': value,
  if (instance.soilMoisture100To255cm case final value?)
    'soil_moisture_100_to_255cm': value,
};
