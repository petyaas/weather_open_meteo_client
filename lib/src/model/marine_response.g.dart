// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineResponse _$MarineResponseFromJson(Map<String, dynamic> json) =>
    MarineResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
      timezone: json['timezone'] as String?,
      timezoneAbbreviation: json['timezone_abbreviation'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
      current: json['current'] == null
          ? null
          : MarineCurrent.fromJson(json['current'] as Map<String, dynamic>),
      currentUnits: json['current_units'] == null
          ? null
          : MarineCurrentUnits.fromJson(
              json['current_units'] as Map<String, dynamic>,
            ),
      hourly: json['hourly'] == null
          ? null
          : MarineHourly.fromJson(json['hourly'] as Map<String, dynamic>),
      hourlyUnits: json['hourly_units'] == null
          ? null
          : MarineHourlyUnits.fromJson(
              json['hourly_units'] as Map<String, dynamic>,
            ),
      daily: json['daily'] == null
          ? null
          : MarineDaily.fromJson(json['daily'] as Map<String, dynamic>),
      dailyUnits: json['daily_units'] == null
          ? null
          : MarineDailyUnits.fromJson(
              json['daily_units'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$MarineResponseToJson(MarineResponse instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'generationtime_ms': ?instance.generationTimeMs,
      'utc_offset_seconds': ?instance.utcOffsetSeconds,
      'timezone': ?instance.timezone,
      'timezone_abbreviation': ?instance.timezoneAbbreviation,
      'elevation': ?instance.elevation,
      'current': ?instance.current?.toJson(),
      'current_units': ?instance.currentUnits?.toJson(),
      'hourly': ?instance.hourly?.toJson(),
      'hourly_units': ?instance.hourlyUnits?.toJson(),
      'daily': ?instance.daily?.toJson(),
      'daily_units': ?instance.dailyUnits?.toJson(),
    };
