import 'package:json_annotation/json_annotation.dart';

import 'marine_current.dart';
import 'marine_current_units.dart';
import 'marine_hourly.dart';
import 'marine_hourly_units.dart';
import 'marine_daily.dart';
import 'marine_daily_units.dart';

part 'marine_response.g.dart';

/// A marine forecast response for a single location.
///
/// Each block is non-null only when the matching parameter was
/// requested, and carries a companion `*Units` object.
@JsonSerializable()
class MarineResponse {
  const MarineResponse({
    required this.latitude,
    required this.longitude,
    this.generationTimeMs,
    this.utcOffsetSeconds,
    this.timezone,
    this.timezoneAbbreviation,
    this.elevation,
    this.current,
    this.currentUnits,
    this.hourly,
    this.hourlyUnits,
    this.daily,
    this.dailyUnits,
  });

  factory MarineResponse.fromJson(Map<String, dynamic> json) =>
      _$MarineResponseFromJson(json);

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

  /// Current sea state, when `current:` was requested.
  final MarineCurrent? current;

  /// Units of the values in [current].
  @JsonKey(name: 'current_units')
  final MarineCurrentUnits? currentUnits;

  /// Hourly series, when `hourly:` was requested.
  final MarineHourly? hourly;

  /// Units of the series in [hourly].
  @JsonKey(name: 'hourly_units')
  final MarineHourlyUnits? hourlyUnits;

  /// Daily series, when `daily:` was requested.
  final MarineDaily? daily;

  /// Units of the series in [daily].
  @JsonKey(name: 'daily_units')
  final MarineDailyUnits? dailyUnits;

  Map<String, dynamic> toJson() => _$MarineResponseToJson(this);
}
