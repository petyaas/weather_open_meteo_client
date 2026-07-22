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
      daily: json['daily'] == null
          ? null
          : FloodDaily.fromJson(json['daily'] as Map<String, dynamic>),
      dailyUnits: json['daily_units'] == null
          ? null
          : FloodDailyUnits.fromJson(
              json['daily_units'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$FloodResponseToJson(FloodResponse instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'generationtime_ms': ?instance.generationTimeMs,
      'utc_offset_seconds': ?instance.utcOffsetSeconds,
      'timezone': ?instance.timezone,
      'timezone_abbreviation': ?instance.timezoneAbbreviation,
      'elevation': ?instance.elevation,
      'daily': ?instance.daily?.toJson(),
      'daily_units': ?instance.dailyUnits?.toJson(),
    };
