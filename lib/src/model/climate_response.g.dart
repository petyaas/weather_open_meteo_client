// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'climate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClimateResponse _$ClimateResponseFromJson(Map<String, dynamic> json) =>
    ClimateResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
      timezone: json['timezone'] as String?,
      timezoneAbbreviation: json['timezone_abbreviation'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
      daily: json['daily'] == null
          ? null
          : ClimateDaily.fromJson(json['daily'] as Map<String, dynamic>),
      dailyUnits: json['daily_units'] == null
          ? null
          : ClimateDailyUnits.fromJson(
              json['daily_units'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ClimateResponseToJson(ClimateResponse instance) =>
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
