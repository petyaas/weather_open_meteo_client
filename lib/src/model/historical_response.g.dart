// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalResponse _$HistoricalResponseFromJson(Map<String, dynamic> json) =>
    HistoricalResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
      timezone: json['timezone'] as String?,
      timezoneAbbreviation: json['timezone_abbreviation'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
      hourly: json['hourly'] == null
          ? null
          : HistoricalHourly.fromJson(json['hourly'] as Map<String, dynamic>),
      hourlyUnits: json['hourly_units'] == null
          ? null
          : HistoricalHourlyUnits.fromJson(
              json['hourly_units'] as Map<String, dynamic>,
            ),
      daily: json['daily'] == null
          ? null
          : HistoricalDaily.fromJson(json['daily'] as Map<String, dynamic>),
      dailyUnits: json['daily_units'] == null
          ? null
          : HistoricalDailyUnits.fromJson(
              json['daily_units'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$HistoricalResponseToJson(HistoricalResponse instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'generationtime_ms': ?instance.generationTimeMs,
      'utc_offset_seconds': ?instance.utcOffsetSeconds,
      'timezone': ?instance.timezone,
      'timezone_abbreviation': ?instance.timezoneAbbreviation,
      'elevation': ?instance.elevation,
      'hourly': ?instance.hourly?.toJson(),
      'hourly_units': ?instance.hourlyUnits?.toJson(),
      'daily': ?instance.daily?.toJson(),
      'daily_units': ?instance.dailyUnits?.toJson(),
    };
