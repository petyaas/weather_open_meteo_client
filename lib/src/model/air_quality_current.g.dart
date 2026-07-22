// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_quality_current.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AirQualityCurrent _$AirQualityCurrentFromJson(Map<String, dynamic> json) =>
    AirQualityCurrent(
      time: const TimeConverter().fromJson(json['time'] as Object),
      interval: (json['interval'] as num?)?.toInt(),
      pm10: (json['pm10'] as num?)?.toDouble(),
      pm25: (json['pm2_5'] as num?)?.toDouble(),
      carbonMonoxide: (json['carbon_monoxide'] as num?)?.toDouble(),
      nitrogenDioxide: (json['nitrogen_dioxide'] as num?)?.toDouble(),
      sulphurDioxide: (json['sulphur_dioxide'] as num?)?.toDouble(),
      ozone: (json['ozone'] as num?)?.toDouble(),
      carbonDioxide: (json['carbon_dioxide'] as num?)?.toDouble(),
      ammonia: (json['ammonia'] as num?)?.toDouble(),
      aerosolOpticalDepth: (json['aerosol_optical_depth'] as num?)?.toDouble(),
      methane: (json['methane'] as num?)?.toDouble(),
      dust: (json['dust'] as num?)?.toDouble(),
      uvIndex: (json['uv_index'] as num?)?.toDouble(),
      uvIndexClearSky: (json['uv_index_clear_sky'] as num?)?.toDouble(),
      alderPollen: (json['alder_pollen'] as num?)?.toDouble(),
      birchPollen: (json['birch_pollen'] as num?)?.toDouble(),
      grassPollen: (json['grass_pollen'] as num?)?.toDouble(),
      mugwortPollen: (json['mugwort_pollen'] as num?)?.toDouble(),
      olivePollen: (json['olive_pollen'] as num?)?.toDouble(),
      ragweedPollen: (json['ragweed_pollen'] as num?)?.toDouble(),
      europeanAqi: (json['european_aqi'] as num?)?.toInt(),
      europeanAqiPm25: (json['european_aqi_pm2_5'] as num?)?.toInt(),
      europeanAqiPm10: (json['european_aqi_pm10'] as num?)?.toInt(),
      europeanAqiNitrogenDioxide:
          (json['european_aqi_nitrogen_dioxide'] as num?)?.toInt(),
      europeanAqiOzone: (json['european_aqi_ozone'] as num?)?.toInt(),
      europeanAqiSulphurDioxide: (json['european_aqi_sulphur_dioxide'] as num?)
          ?.toInt(),
      usAqi: (json['us_aqi'] as num?)?.toInt(),
      usAqiPm25: (json['us_aqi_pm2_5'] as num?)?.toInt(),
      usAqiPm10: (json['us_aqi_pm10'] as num?)?.toInt(),
      usAqiNitrogenDioxide: (json['us_aqi_nitrogen_dioxide'] as num?)?.toInt(),
      usAqiOzone: (json['us_aqi_ozone'] as num?)?.toInt(),
      usAqiSulphurDioxide: (json['us_aqi_sulphur_dioxide'] as num?)?.toInt(),
      usAqiCarbonMonoxide: (json['us_aqi_carbon_monoxide'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AirQualityCurrentToJson(AirQualityCurrent instance) =>
    <String, dynamic>{
      'time': const TimeConverter().toJson(instance.time),
      'interval': ?instance.interval,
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
