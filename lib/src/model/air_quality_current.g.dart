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
      europeanAqiSulphurDioxide:
          (json['european_aqi_sulphur_dioxide'] as num?)?.toInt(),
      usAqi: (json['us_aqi'] as num?)?.toInt(),
      usAqiPm25: (json['us_aqi_pm2_5'] as num?)?.toInt(),
      usAqiPm10: (json['us_aqi_pm10'] as num?)?.toInt(),
      usAqiNitrogenDioxide: (json['us_aqi_nitrogen_dioxide'] as num?)?.toInt(),
      usAqiOzone: (json['us_aqi_ozone'] as num?)?.toInt(),
      usAqiSulphurDioxide: (json['us_aqi_sulphur_dioxide'] as num?)?.toInt(),
      usAqiCarbonMonoxide: (json['us_aqi_carbon_monoxide'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AirQualityCurrentToJson(
  AirQualityCurrent instance,
) => <String, dynamic>{
  'time': const TimeConverter().toJson(instance.time),
  if (instance.interval case final value?) 'interval': value,
  if (instance.pm10 case final value?) 'pm10': value,
  if (instance.pm25 case final value?) 'pm2_5': value,
  if (instance.carbonMonoxide case final value?) 'carbon_monoxide': value,
  if (instance.nitrogenDioxide case final value?) 'nitrogen_dioxide': value,
  if (instance.sulphurDioxide case final value?) 'sulphur_dioxide': value,
  if (instance.ozone case final value?) 'ozone': value,
  if (instance.carbonDioxide case final value?) 'carbon_dioxide': value,
  if (instance.ammonia case final value?) 'ammonia': value,
  if (instance.aerosolOpticalDepth case final value?)
    'aerosol_optical_depth': value,
  if (instance.methane case final value?) 'methane': value,
  if (instance.dust case final value?) 'dust': value,
  if (instance.uvIndex case final value?) 'uv_index': value,
  if (instance.uvIndexClearSky case final value?) 'uv_index_clear_sky': value,
  if (instance.alderPollen case final value?) 'alder_pollen': value,
  if (instance.birchPollen case final value?) 'birch_pollen': value,
  if (instance.grassPollen case final value?) 'grass_pollen': value,
  if (instance.mugwortPollen case final value?) 'mugwort_pollen': value,
  if (instance.olivePollen case final value?) 'olive_pollen': value,
  if (instance.ragweedPollen case final value?) 'ragweed_pollen': value,
  if (instance.europeanAqi case final value?) 'european_aqi': value,
  if (instance.europeanAqiPm25 case final value?) 'european_aqi_pm2_5': value,
  if (instance.europeanAqiPm10 case final value?) 'european_aqi_pm10': value,
  if (instance.europeanAqiNitrogenDioxide case final value?)
    'european_aqi_nitrogen_dioxide': value,
  if (instance.europeanAqiOzone case final value?) 'european_aqi_ozone': value,
  if (instance.europeanAqiSulphurDioxide case final value?)
    'european_aqi_sulphur_dioxide': value,
  if (instance.usAqi case final value?) 'us_aqi': value,
  if (instance.usAqiPm25 case final value?) 'us_aqi_pm2_5': value,
  if (instance.usAqiPm10 case final value?) 'us_aqi_pm10': value,
  if (instance.usAqiNitrogenDioxide case final value?)
    'us_aqi_nitrogen_dioxide': value,
  if (instance.usAqiOzone case final value?) 'us_aqi_ozone': value,
  if (instance.usAqiSulphurDioxide case final value?)
    'us_aqi_sulphur_dioxide': value,
  if (instance.usAqiCarbonMonoxide case final value?)
    'us_aqi_carbon_monoxide': value,
};
