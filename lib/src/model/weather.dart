import 'package:json_annotation/json_annotation.dart';

import 'current_units.dart';
import 'current_weather.dart';
import 'daily_units.dart';
import 'daily_weather.dart';
import 'hourly_units.dart';
import 'hourly_weather.dart';
import 'minutely15_units.dart';
import 'minutely15_weather.dart';

part 'weather.g.dart';

/// A forecast response for a single location.
///
/// [current], [minutely15], [hourly] and [daily] are non-null only when the
/// matching parameter was requested, and each carries a companion `*Units`
/// object describing the unit of every value it holds.
@JsonSerializable()
class Weather {
  const Weather({
    required this.latitude,
    required this.longitude,
    this.generationTimeMs,
    this.utcOffsetSeconds,
    this.timezone,
    this.timezoneAbbreviation,
    this.elevation,
    this.current,
    this.currentUnits,
    this.minutely15,
    this.minutely15Units,
    this.hourly,
    this.hourlyUnits,
    this.daily,
    this.dailyUnits,
  });

  factory Weather.fromJson(Map<String, dynamic> json) =>
      _$WeatherFromJson(json);

  /// WGS84 latitude of the grid cell the forecast was taken from.
  ///
  /// This is the centre of the resolved grid cell, so it differs slightly from
  /// the requested coordinate.
  final double latitude;

  /// WGS84 longitude of the grid cell the forecast was taken from.
  final double longitude;

  /// Time the server spent generating the response, in milliseconds.
  @JsonKey(name: 'generationtime_ms')
  final double? generationTimeMs;

  /// Offset of [timezone] from UTC, in seconds, applied to all timestamps.
  @JsonKey(name: 'utc_offset_seconds')
  final int? utcOffsetSeconds;

  /// Resolved timezone name, e.g. `Europe/London`.
  final String? timezone;

  /// Short form of [timezone], e.g. `BST`.
  @JsonKey(name: 'timezone_abbreviation')
  final String? timezoneAbbreviation;

  /// Elevation of the grid cell above sea level, in metres.
  final double? elevation;

  /// Current conditions, when `current:` was requested.
  final CurrentWeather? current;

  /// Units of the values in [current].
  @JsonKey(name: 'current_units')
  final CurrentUnits? currentUnits;

  /// 15-minutely series, when `minutely15:` was requested.
  @JsonKey(name: 'minutely_15')
  final Minutely15Weather? minutely15;

  /// Units of the series in [minutely15].
  @JsonKey(name: 'minutely_15_units')
  final Minutely15Units? minutely15Units;

  /// Hourly series, when `hourly:` was requested.
  final HourlyWeather? hourly;

  /// Units of the series in [hourly].
  @JsonKey(name: 'hourly_units')
  final HourlyUnits? hourlyUnits;

  /// Daily series, when `daily:` was requested.
  final DailyWeather? daily;

  /// Units of the series in [daily].
  @JsonKey(name: 'daily_units')
  final DailyUnits? dailyUnits;

  Map<String, dynamic> toJson() => _$WeatherToJson(this);
}
