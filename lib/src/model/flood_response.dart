import 'package:json_annotation/json_annotation.dart';

import 'flood_daily.dart';
import 'flood_daily_units.dart';

part 'flood_response.g.dart';

/// A river discharge response for a single location.
///
/// Each block is non-null only when the matching parameter was
/// requested, and carries a companion `*Units` object.
@JsonSerializable()
class FloodResponse {
  const FloodResponse({
    required this.latitude,
    required this.longitude,
    this.generationTimeMs,
    this.utcOffsetSeconds,
    this.timezone,
    this.timezoneAbbreviation,
    this.elevation,
    this.daily,
    this.dailyUnits,
  });

  factory FloodResponse.fromJson(Map<String, dynamic> json) =>
      _$FloodResponseFromJson(json);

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

  /// Daily series, when `daily:` was requested.
  final FloodDaily? daily;

  /// Units of the series in [daily].
  @JsonKey(name: 'daily_units')
  final FloodDailyUnits? dailyUnits;

  Map<String, dynamic> toJson() => _$FloodResponseToJson(this);
}
