// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HourlyWeather _$HourlyWeatherFromJson(
  Map<String, dynamic> json,
) => HourlyWeather(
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
  windSpeed10m: (json['wind_speed_10m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed80m: (json['wind_speed_80m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed120m: (json['wind_speed_120m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windSpeed180m: (json['wind_speed_180m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection10m: (json['wind_direction_10m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection80m: (json['wind_direction_80m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection120m: (json['wind_direction_120m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windDirection180m: (json['wind_direction_180m'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windGusts10m: (json['wind_gusts_10m'] as List<dynamic>?)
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
  vapourPressureDeficit: (json['vapour_pressure_deficit'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  cape: (json['cape'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  evapotranspiration: (json['evapotranspiration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  et0FaoEvapotranspiration:
      (json['et0_fao_evapotranspiration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitation: (json['precipitation'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  precipitationProbability:
      (json['precipitation_probability'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  snowfall: (json['snowfall'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  rain: (json['rain'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  showers: (json['showers'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  weatherCode: (json['weather_code'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toInt())
      .toList(),
  snowDepth: (json['snow_depth'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  freezingLevelHeight: (json['freezing_level_height'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  visibility: (json['visibility'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  isDay: (json['is_day'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toInt())
      .toList(),
  soilTemperature0cm: (json['soil_temperature_0cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilTemperature6cm: (json['soil_temperature_6cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilTemperature18cm: (json['soil_temperature_18cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilTemperature54cm: (json['soil_temperature_54cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture0To1cm: (json['soil_moisture_0_to_1cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture1To3cm: (json['soil_moisture_1_to_3cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture3To9cm: (json['soil_moisture_3_to_9cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture9To27cm: (json['soil_moisture_9_to_27cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  soilMoisture27To81cm: (json['soil_moisture_27_to_81cm'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$HourlyWeatherToJson(HourlyWeather instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'temperature_2m': ?instance.temperature2m,
      'relative_humidity_2m': ?instance.relativeHumidity2m,
      'dew_point_2m': ?instance.dewPoint2m,
      'apparent_temperature': ?instance.apparentTemperature,
      'pressure_msl': ?instance.pressureMsl,
      'surface_pressure': ?instance.surfacePressure,
      'cloud_cover': ?instance.cloudCover,
      'cloud_cover_low': ?instance.cloudCoverLow,
      'cloud_cover_mid': ?instance.cloudCoverMid,
      'cloud_cover_high': ?instance.cloudCoverHigh,
      'wind_speed_10m': ?instance.windSpeed10m,
      'wind_speed_80m': ?instance.windSpeed80m,
      'wind_speed_120m': ?instance.windSpeed120m,
      'wind_speed_180m': ?instance.windSpeed180m,
      'wind_direction_10m': ?instance.windDirection10m,
      'wind_direction_80m': ?instance.windDirection80m,
      'wind_direction_120m': ?instance.windDirection120m,
      'wind_direction_180m': ?instance.windDirection180m,
      'wind_gusts_10m': ?instance.windGusts10m,
      'shortwave_radiation': ?instance.shortwaveRadiation,
      'direct_radiation': ?instance.directRadiation,
      'direct_normal_irradiance': ?instance.directNormalIrradiance,
      'diffuse_radiation': ?instance.diffuseRadiation,
      'global_tilted_irradiance': ?instance.globalTiltedIrradiance,
      'vapour_pressure_deficit': ?instance.vapourPressureDeficit,
      'cape': ?instance.cape,
      'evapotranspiration': ?instance.evapotranspiration,
      'et0_fao_evapotranspiration': ?instance.et0FaoEvapotranspiration,
      'precipitation': ?instance.precipitation,
      'precipitation_probability': ?instance.precipitationProbability,
      'snowfall': ?instance.snowfall,
      'rain': ?instance.rain,
      'showers': ?instance.showers,
      'weather_code': ?instance.weatherCode,
      'snow_depth': ?instance.snowDepth,
      'freezing_level_height': ?instance.freezingLevelHeight,
      'visibility': ?instance.visibility,
      'is_day': ?instance.isDay,
      'soil_temperature_0cm': ?instance.soilTemperature0cm,
      'soil_temperature_6cm': ?instance.soilTemperature6cm,
      'soil_temperature_18cm': ?instance.soilTemperature18cm,
      'soil_temperature_54cm': ?instance.soilTemperature54cm,
      'soil_moisture_0_to_1cm': ?instance.soilMoisture0To1cm,
      'soil_moisture_1_to_3cm': ?instance.soilMoisture1To3cm,
      'soil_moisture_3_to_9cm': ?instance.soilMoisture3To9cm,
      'soil_moisture_9_to_27cm': ?instance.soilMoisture9To27cm,
      'soil_moisture_27_to_81cm': ?instance.soilMoisture27To81cm,
    };
