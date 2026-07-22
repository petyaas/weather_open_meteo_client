import 'package:json_annotation/json_annotation.dart';

import 'climate_daily.dart';
import 'climate_daily_units.dart';

part 'climate_response.g.dart';

/// A downscaled climate projection response for a single location.
///
/// Each block is non-null only when the matching parameter was
/// requested, and carries a companion `*Units` object.
@JsonSerializable()
class ClimateResponse {
  const ClimateResponse({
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

  factory ClimateResponse.fromJson(Map<String, dynamic> json) =>
      _$ClimateResponseFromJson(json);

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
  final ClimateDaily? daily;

  /// Units of the series in [daily].
  @JsonKey(name: 'daily_units')
  final ClimateDailyUnits? dailyUnits;

  Map<String, dynamic> toJson() => _$ClimateResponseToJson(this);
}
