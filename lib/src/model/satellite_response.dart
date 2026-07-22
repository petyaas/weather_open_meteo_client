import 'package:json_annotation/json_annotation.dart';

import 'satellite_hourly.dart';
import 'satellite_hourly_units.dart';
import 'satellite_daily.dart';
import 'satellite_daily_units.dart';

part 'satellite_response.g.dart';

/// A satellite radiation response for a single location.
///
/// Each block is non-null only when the matching parameter was
/// requested, and carries a companion `*Units` object.
@JsonSerializable()
class SatelliteResponse {
  const SatelliteResponse({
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

  factory SatelliteResponse.fromJson(Map<String, dynamic> json) =>
      _$SatelliteResponseFromJson(json);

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
  final SatelliteHourly? hourly;

  /// Units of the series in [hourly].
  @JsonKey(name: 'hourly_units')
  final SatelliteHourlyUnits? hourlyUnits;

  /// Daily series, when `daily:` was requested.
  final SatelliteDaily? daily;

  /// Units of the series in [daily].
  @JsonKey(name: 'daily_units')
  final SatelliteDailyUnits? dailyUnits;

  Map<String, dynamic> toJson() => _$SatelliteResponseToJson(this);
}
