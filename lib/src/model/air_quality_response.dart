import 'package:json_annotation/json_annotation.dart';

import 'air_quality_current.dart';
import 'air_quality_current_units.dart';
import 'air_quality_hourly.dart';
import 'air_quality_hourly_units.dart';

part 'air_quality_response.g.dart';

/// An air quality response for a single location.
///
/// Each block is non-null only when the matching parameter was
/// requested, and carries a companion `*Units` object.
@JsonSerializable()
class AirQualityResponse {
  const AirQualityResponse({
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
  });

  factory AirQualityResponse.fromJson(Map<String, dynamic> json) =>
      _$AirQualityResponseFromJson(json);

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

  /// Current pollutant levels, when `current:` was requested.
  final AirQualityCurrent? current;

  /// Units of the values in [current].
  @JsonKey(name: 'current_units')
  final AirQualityCurrentUnits? currentUnits;

  /// Hourly series, when `hourly:` was requested.
  final AirQualityHourly? hourly;

  /// Units of the series in [hourly].
  @JsonKey(name: 'hourly_units')
  final AirQualityHourlyUnits? hourlyUnits;

  Map<String, dynamic> toJson() => _$AirQualityResponseToJson(this);
}
