// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_quality_current_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AirQualityCurrentUnits _$AirQualityCurrentUnitsFromJson(
  Map<String, dynamic> json,
) => AirQualityCurrentUnits(
  time: json['time'] as String?,
  interval: json['interval'] as String?,
  pm10: json['pm10'] as String?,
  pm25: json['pm2_5'] as String?,
  carbonMonoxide: json['carbon_monoxide'] as String?,
  nitrogenDioxide: json['nitrogen_dioxide'] as String?,
  sulphurDioxide: json['sulphur_dioxide'] as String?,
  ozone: json['ozone'] as String?,
  carbonDioxide: json['carbon_dioxide'] as String?,
  ammonia: json['ammonia'] as String?,
  aerosolOpticalDepth: json['aerosol_optical_depth'] as String?,
  methane: json['methane'] as String?,
  dust: json['dust'] as String?,
  uvIndex: json['uv_index'] as String?,
  uvIndexClearSky: json['uv_index_clear_sky'] as String?,
  alderPollen: json['alder_pollen'] as String?,
  birchPollen: json['birch_pollen'] as String?,
  grassPollen: json['grass_pollen'] as String?,
  mugwortPollen: json['mugwort_pollen'] as String?,
  olivePollen: json['olive_pollen'] as String?,
  ragweedPollen: json['ragweed_pollen'] as String?,
  europeanAqi: json['european_aqi'] as String?,
  europeanAqiPm25: json['european_aqi_pm2_5'] as String?,
  europeanAqiPm10: json['european_aqi_pm10'] as String?,
  europeanAqiNitrogenDioxide: json['european_aqi_nitrogen_dioxide'] as String?,
  europeanAqiOzone: json['european_aqi_ozone'] as String?,
  europeanAqiSulphurDioxide: json['european_aqi_sulphur_dioxide'] as String?,
  usAqi: json['us_aqi'] as String?,
  usAqiPm25: json['us_aqi_pm2_5'] as String?,
  usAqiPm10: json['us_aqi_pm10'] as String?,
  usAqiNitrogenDioxide: json['us_aqi_nitrogen_dioxide'] as String?,
  usAqiOzone: json['us_aqi_ozone'] as String?,
  usAqiSulphurDioxide: json['us_aqi_sulphur_dioxide'] as String?,
  usAqiCarbonMonoxide: json['us_aqi_carbon_monoxide'] as String?,
);

Map<String, dynamic> _$AirQualityCurrentUnitsToJson(
  AirQualityCurrentUnits instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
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
