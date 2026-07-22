import 'package:json_annotation/json_annotation.dart';

import 'historical_hourly.dart';
import 'historical_hourly_units.dart';
import 'historical_daily.dart';
import 'historical_daily_units.dart';

part 'historical_response.g.dart';

/// A reanalysis response for a single location.
///
/// Each block is non-null only when the matching parameter was
/// requested, and carries a companion `*Units` object.
@JsonSerializable()
class HistoricalResponse {
  const HistoricalResponse({
    required this.latitude,
    required this.longitude,
    this.generationTimeMs,
    this.utcOffsetSeconds,
    this.timezone,
    this.timezoneAbbreviation,
    this.elevation,
    this.hourly,
    this.hourlyUnits,
    this.daily,
    this.dailyUnits,
  });

  factory HistoricalResponse.fromJson(Map<String, dynamic> json) =>
      _$HistoricalResponseFromJson(json);

  /// WGS84 latitude of the grid cell the data was taken from.
  final double latitude;

  /// WGS84 longitude of the grid cell the data was taken from.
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

  /// Hourly series, when `hourly:` was requested.
  final HistoricalHourly? hourly;

  /// Units of the series in [hourly].
  @JsonKey(name: 'hourly_units')
  final HistoricalHourlyUnits? hourlyUnits;

  /// Daily series, when `daily:` was requested.
  final HistoricalDaily? daily;

  /// Units of the series in [daily].
  @JsonKey(name: 'daily_units')
  final HistoricalDailyUnits? dailyUnits;

  Map<String, dynamic> toJson() => _$HistoricalResponseToJson(this);
}
