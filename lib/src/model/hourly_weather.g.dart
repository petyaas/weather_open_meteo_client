// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HourlyWeather _$HourlyWeatherFromJson(Map<String, dynamic> json) =>
    HourlyWeather(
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
      windSpeed10m:
          (json['wind_speed_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windSpeed80m:
          (json['wind_speed_80m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windSpeed120m:
          (json['wind_speed_120m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windSpeed180m:
          (json['wind_speed_180m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection10m:
          (json['wind_direction_10m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection80m:
          (json['wind_direction_80m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection120m:
          (json['wind_direction_120m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windDirection180m:
          (json['wind_direction_180m'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      windGusts10m:
          (json['wind_gusts_10m'] as List<dynamic>?)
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
      vapourPressureDeficit:
          (json['vapour_pressure_deficit'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      cape:
          (json['cape'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      evapotranspiration:
          (json['evapotranspiration'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      et0FaoEvapotranspiration:
          (json['et0_fao_evapotranspiration'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      precipitation:
          (json['precipitation'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      precipitationProbability:
          (json['precipitation_probability'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      snowfall:
          (json['snowfall'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      rain:
          (json['rain'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      showers:
          (json['showers'] as List<dynamic>?)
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
      freezingLevelHeight:
          (json['freezing_level_height'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      visibility:
          (json['visibility'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      isDay:
          (json['is_day'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      soilTemperature0cm:
          (json['soil_temperature_0cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilTemperature6cm:
          (json['soil_temperature_6cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilTemperature18cm:
          (json['soil_temperature_18cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilTemperature54cm:
          (json['soil_temperature_54cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture0To1cm:
          (json['soil_moisture_0_to_1cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture1To3cm:
          (json['soil_moisture_1_to_3cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture3To9cm:
          (json['soil_moisture_3_to_9cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture9To27cm:
          (json['soil_moisture_9_to_27cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      soilMoisture27To81cm:
          (json['soil_moisture_27_to_81cm'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
    );

Map<String, dynamic> _$HourlyWeatherToJson(
  HourlyWeather instance,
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
  if (instance.cloudCover case final value?) 'cloud_cover': value,
  if (instance.cloudCoverLow case final value?) 'cloud_cover_low': value,
  if (instance.cloudCoverMid case final value?) 'cloud_cover_mid': value,
  if (instance.cloudCoverHigh case final value?) 'cloud_cover_high': value,
  if (instance.windSpeed10m case final value?) 'wind_speed_10m': value,
  if (instance.windSpeed80m case final value?) 'wind_speed_80m': value,
  if (instance.windSpeed120m case final value?) 'wind_speed_120m': value,
  if (instance.windSpeed180m case final value?) 'wind_speed_180m': value,
  if (instance.windDirection10m case final value?) 'wind_direction_10m': value,
  if (instance.windDirection80m case final value?) 'wind_direction_80m': value,
  if (instance.windDirection120m case final value?)
    'wind_direction_120m': value,
  if (instance.windDirection180m case final value?)
    'wind_direction_180m': value,
  if (instance.windGusts10m case final value?) 'wind_gusts_10m': value,
  if (instance.shortwaveRadiation case final value?)
    'shortwave_radiation': value,
  if (instance.directRadiation case final value?) 'direct_radiation': value,
  if (instance.directNormalIrradiance case final value?)
    'direct_normal_irradiance': value,
  if (instance.diffuseRadiation case final value?) 'diffuse_radiation': value,
  if (instance.globalTiltedIrradiance case final value?)
    'global_tilted_irradiance': value,
  if (instance.vapourPressureDeficit case final value?)
    'vapour_pressure_deficit': value,
  if (instance.cape case final value?) 'cape': value,
  if (instance.evapotranspiration case final value?)
    'evapotranspiration': value,
  if (instance.et0FaoEvapotranspiration case final value?)
    'et0_fao_evapotranspiration': value,
  if (instance.precipitation case final value?) 'precipitation': value,
  if (instance.precipitationProbability case final value?)
    'precipitation_probability': value,
  if (instance.snowfall case final value?) 'snowfall': value,
  if (instance.rain case final value?) 'rain': value,
  if (instance.showers case final value?) 'showers': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.snowDepth case final value?) 'snow_depth': value,
  if (instance.freezingLevelHeight case final value?)
    'freezing_level_height': value,
  if (instance.visibility case final value?) 'visibility': value,
  if (instance.isDay case final value?) 'is_day': value,
  if (instance.soilTemperature0cm case final value?)
    'soil_temperature_0cm': value,
  if (instance.soilTemperature6cm case final value?)
    'soil_temperature_6cm': value,
  if (instance.soilTemperature18cm case final value?)
    'soil_temperature_18cm': value,
  if (instance.soilTemperature54cm case final value?)
    'soil_temperature_54cm': value,
  if (instance.soilMoisture0To1cm case final value?)
    'soil_moisture_0_to_1cm': value,
  if (instance.soilMoisture1To3cm case final value?)
    'soil_moisture_1_to_3cm': value,
  if (instance.soilMoisture3To9cm case final value?)
    'soil_moisture_3_to_9cm': value,
  if (instance.soilMoisture9To27cm case final value?)
    'soil_moisture_9_to_27cm': value,
  if (instance.soilMoisture27To81cm case final value?)
    'soil_moisture_27_to_81cm': value,
};
