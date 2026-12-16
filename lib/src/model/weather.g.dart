// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Weather _$WeatherFromJson(Map<String, dynamic> json) => Weather(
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
          : CurrentWeather.fromJson(json['current'] as Map<String, dynamic>),
  currentUnits:
      json['current_units'] == null
          ? null
          : CurrentUnits.fromJson(
            json['current_units'] as Map<String, dynamic>,
          ),
  minutely15:
      json['minutely_15'] == null
          ? null
          : Minutely15Weather.fromJson(
            json['minutely_15'] as Map<String, dynamic>,
          ),
  minutely15Units:
      json['minutely_15_units'] == null
          ? null
          : Minutely15Units.fromJson(
            json['minutely_15_units'] as Map<String, dynamic>,
          ),
  hourly:
      json['hourly'] == null
          ? null
          : HourlyWeather.fromJson(json['hourly'] as Map<String, dynamic>),
  hourlyUnits:
      json['hourly_units'] == null
          ? null
          : HourlyUnits.fromJson(json['hourly_units'] as Map<String, dynamic>),
  daily:
      json['daily'] == null
          ? null
          : DailyWeather.fromJson(json['daily'] as Map<String, dynamic>),
  dailyUnits:
      json['daily_units'] == null
          ? null
          : DailyUnits.fromJson(json['daily_units'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WeatherToJson(Weather instance) => <String, dynamic>{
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
  if (instance.minutely15?.toJson() case final value?) 'minutely_15': value,
  if (instance.minutely15Units?.toJson() case final value?)
    'minutely_15_units': value,
  if (instance.hourly?.toJson() case final value?) 'hourly': value,
  if (instance.hourlyUnits?.toJson() case final value?) 'hourly_units': value,
  if (instance.daily?.toJson() case final value?) 'daily': value,
  if (instance.dailyUnits?.toJson() case final value?) 'daily_units': value,
};
