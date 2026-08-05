// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_quality_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AirQualityHourly _$AirQualityHourlyFromJson(Map<String, dynamic> json) =>
    AirQualityHourly(
      time: const TimeListConverter().fromJson(json['time'] as List),
      pm10:
          (json['pm10'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      pm25:
          (json['pm2_5'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      carbonMonoxide:
          (json['carbon_monoxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      nitrogenDioxide:
          (json['nitrogen_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      sulphurDioxide:
          (json['sulphur_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      ozone:
          (json['ozone'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      carbonDioxide:
          (json['carbon_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      ammonia:
          (json['ammonia'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      aerosolOpticalDepth:
          (json['aerosol_optical_depth'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      methane:
          (json['methane'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      dust:
          (json['dust'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      uvIndex:
          (json['uv_index'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      uvIndexClearSky:
          (json['uv_index_clear_sky'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      alderPollen:
          (json['alder_pollen'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      birchPollen:
          (json['birch_pollen'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      grassPollen:
          (json['grass_pollen'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      mugwortPollen:
          (json['mugwort_pollen'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      olivePollen:
          (json['olive_pollen'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      ragweedPollen:
          (json['ragweed_pollen'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toDouble())
              .toList(),
      europeanAqi:
          (json['european_aqi'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      europeanAqiPm25:
          (json['european_aqi_pm2_5'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      europeanAqiPm10:
          (json['european_aqi_pm10'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      europeanAqiNitrogenDioxide:
          (json['european_aqi_nitrogen_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      europeanAqiOzone:
          (json['european_aqi_ozone'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      europeanAqiSulphurDioxide:
          (json['european_aqi_sulphur_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqi:
          (json['us_aqi'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqiPm25:
          (json['us_aqi_pm2_5'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqiPm10:
          (json['us_aqi_pm10'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqiNitrogenDioxide:
          (json['us_aqi_nitrogen_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqiOzone:
          (json['us_aqi_ozone'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqiSulphurDioxide:
          (json['us_aqi_sulphur_dioxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
      usAqiCarbonMonoxide:
          (json['us_aqi_carbon_monoxide'] as List<dynamic>?)
              ?.map((e) => (e as num?)?.toInt())
              .toList(),
    );

Map<String, dynamic> _$AirQualityHourlyToJson(
  AirQualityHourly instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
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
