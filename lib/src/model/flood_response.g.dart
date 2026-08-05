// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flood_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FloodResponse _$FloodResponseFromJson(Map<String, dynamic> json) =>
    FloodResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
      timezone: json['timezone'] as String?,
      timezoneAbbreviation: json['timezone_abbreviation'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
      daily:
          json['daily'] == null
              ? null
              : FloodDaily.fromJson(json['daily'] as Map<String, dynamic>),
      dailyUnits:
          json['daily_units'] == null
              ? null
              : FloodDailyUnits.fromJson(
                json['daily_units'] as Map<String, dynamic>,
              ),
    );

Map<String, dynamic> _$FloodResponseToJson(
  FloodResponse instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  if (instance.generationTimeMs case final value?) 'generationtime_ms': value,
  if (instance.utcOffsetSeconds case final value?) 'utc_offset_seconds': value,
  if (instance.timezone case final value?) 'timezone': value,
  if (instance.timezoneAbbreviation case final value?)
    'timezone_abbreviation': value,
  if (instance.elevation case final value?) 'elevation': value,
  if (instance.daily?.toJson() case final value?) 'daily': value,
  if (instance.dailyUnits?.toJson() case final value?) 'daily_units': value,
};
