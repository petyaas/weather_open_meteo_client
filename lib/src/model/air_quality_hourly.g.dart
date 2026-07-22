// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_quality_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AirQualityHourly _$AirQualityHourlyFromJson(Map<String, dynamic> json) =>
    AirQualityHourly(
      time: const TimeListConverter().fromJson(json['time'] as List),
      pm10: (json['pm10'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      pm25: (json['pm2_5'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      carbonMonoxide: (json['carbon_monoxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      nitrogenDioxide: (json['nitrogen_dioxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      sulphurDioxide: (json['sulphur_dioxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      ozone: (json['ozone'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      carbonDioxide: (json['carbon_dioxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      ammonia: (json['ammonia'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      aerosolOpticalDepth: (json['aerosol_optical_depth'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      methane: (json['methane'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      dust: (json['dust'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      uvIndex: (json['uv_index'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      uvIndexClearSky: (json['uv_index_clear_sky'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      alderPollen: (json['alder_pollen'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      birchPollen: (json['birch_pollen'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      grassPollen: (json['grass_pollen'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      mugwortPollen: (json['mugwort_pollen'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      olivePollen: (json['olive_pollen'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      ragweedPollen: (json['ragweed_pollen'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
      europeanAqi: (json['european_aqi'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      europeanAqiPm25: (json['european_aqi_pm2_5'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      europeanAqiPm10: (json['european_aqi_pm10'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      europeanAqiNitrogenDioxide:
          (json['european_aqi_nitrogen_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      europeanAqiOzone: (json['european_aqi_ozone'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      europeanAqiSulphurDioxide:
          (json['european_aqi_sulphur_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqi: (json['us_aqi'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      usAqiPm25: (json['us_aqi_pm2_5'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      usAqiPm10: (json['us_aqi_pm10'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      usAqiNitrogenDioxide: (json['us_aqi_nitrogen_dioxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      usAqiOzone: (json['us_aqi_ozone'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      usAqiSulphurDioxide: (json['us_aqi_sulphur_dioxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
      usAqiCarbonMonoxide: (json['us_aqi_carbon_monoxide'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
    );

Map<String, dynamic> _$AirQualityHourlyToJson(AirQualityHourly instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'pm10': ?instance.pm10,
      'pm2_5': ?instance.pm25,
      'carbon_monoxide': ?instance.carbonMonoxide,
      'nitrogen_dioxide': ?instance.nitrogenDioxide,
      'sulphur_dioxide': ?instance.sulphurDioxide,
      'ozone': ?instance.ozone,
      'carbon_dioxide': ?instance.carbonDioxide,
      'ammonia': ?instance.ammonia,
      'aerosol_optical_depth': ?instance.aerosolOpticalDepth,
      'methane': ?instance.methane,
      'dust': ?instance.dust,
      'uv_index': ?instance.uvIndex,
      'uv_index_clear_sky': ?instance.uvIndexClearSky,
      'alder_pollen': ?instance.alderPollen,
      'birch_pollen': ?instance.birchPollen,
      'grass_pollen': ?instance.grassPollen,
      'mugwort_pollen': ?instance.mugwortPollen,
      'olive_pollen': ?instance.olivePollen,
      'ragweed_pollen': ?instance.ragweedPollen,
      'european_aqi': ?instance.europeanAqi,
      'european_aqi_pm2_5': ?instance.europeanAqiPm25,
      'european_aqi_pm10': ?instance.europeanAqiPm10,
      'european_aqi_nitrogen_dioxide': ?instance.europeanAqiNitrogenDioxide,
      'european_aqi_ozone': ?instance.europeanAqiOzone,
      'european_aqi_sulphur_dioxide': ?instance.europeanAqiSulphurDioxide,
      'us_aqi': ?instance.usAqi,
      'us_aqi_pm2_5': ?instance.usAqiPm25,
      'us_aqi_pm10': ?instance.usAqiPm10,
      'us_aqi_nitrogen_dioxide': ?instance.usAqiNitrogenDioxide,
      'us_aqi_ozone': ?instance.usAqiOzone,
      'us_aqi_sulphur_dioxide': ?instance.usAqiSulphurDioxide,
      'us_aqi_carbon_monoxide': ?instance.usAqiCarbonMonoxide,
    };
