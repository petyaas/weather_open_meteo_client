// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_quality_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AirQualityResponse _$AirQualityResponseFromJson(
  Map<String, dynamic> json,
) => AirQualityResponse(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
  utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
  timezone: json['timezone'] as String?,
  timezoneAbbreviation: json['timezone_abbreviation'] as String?,
  elevation: (json['elevation'] as num?)?.toDouble(),
  current:
      json['current'] == null
          ? null
          : AirQualityCurrent.fromJson(json['current'] as Map<String, dynamic>),
  currentUnits:
      json['current_units'] == null
          ? null
          : AirQualityCurrentUnits.fromJson(
            json['current_units'] as Map<String, dynamic>,
          ),
  hourly:
      json['hourly'] == null
          ? null
          : AirQualityHourly.fromJson(json['hourly'] as Map<String, dynamic>),
  hourlyUnits:
      json['hourly_units'] == null
          ? null
          : AirQualityHourlyUnits.fromJson(
            json['hourly_units'] as Map<String, dynamic>,
          ),
);

Map<String, dynamic> _$AirQualityResponseToJson(
  AirQualityResponse instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  if (instance.generationTimeMs case final value?) 'generationtime_ms': value,
  if (instance.utcOffsetSeconds case final value?) 'utc_offset_seconds': value,
  if (instance.timezone case final value?) 'timezone': value,
  if (instance.timezoneAbbreviation case final value?)
    'timezone_abbreviation': value,
  if (instance.elevation case final value?) 'elevation': value,
  if (instance.current?.toJson() case final value?) 'current': value,
  if (instance.currentUnits?.toJson() case final value?) 'current_units': value,
  if (instance.hourly?.toJson() case final value?) 'hourly': value,
  if (instance.hourlyUnits?.toJson() case final value?) 'hourly_units': value,
};
