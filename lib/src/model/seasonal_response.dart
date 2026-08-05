import 'ensemble_response.dart';

/// A seasonal forecast response for a single location.
///
/// Seasonal forecasts are ensembles — the API returns up to 51 members per
/// variable — so the daily block reuses [EnsembleSeries] rather than typed
/// fields. See its documentation for how to reach individual members.
///
/// The API also documents a `six_hourly` block, but the parameter is silently
/// ignored by the server and no such block is ever returned, so it is not
/// modelled here.
class SeasonalResponse {
  const SeasonalResponse({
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

  factory SeasonalResponse.fromJson(Map<String, dynamic> json) {
    final daily = json['daily'];
    final units = json['daily_units'];
    return SeasonalResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
      timezone: json['timezone'] as String?,
      timezoneAbbreviation: json['timezone_abbreviation'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
      daily:
          daily is Map<String, dynamic> ? EnsembleSeries.fromJson(daily) : null,
      dailyUnits:
          units is Map<String, dynamic>
              ? {
                for (final entry in units.entries)
                  entry.key: entry.value as String,
              }
              : null,
    );
  }

  /// WGS84 latitude of the grid cell the forecast was taken from.
  final double latitude;

  /// WGS84 longitude of the grid cell the forecast was taken from.
  final double longitude;

  /// Time the server spent generating the response, in milliseconds.
  final double? generationTimeMs;

  /// Offset of [timezone] from UTC, in seconds, applied to all timestamps.
  final int? utcOffsetSeconds;

  /// Resolved timezone name, e.g. `Europe/London`.
  final String? timezone;

  /// Short form of [timezone], e.g. `BST`.
  final String? timezoneAbbreviation;

  /// Elevation of the grid cell above sea level, in metres.
  final double? elevation;

  /// Daily series, when `daily:` was requested.
  final EnsembleSeries? daily;

  /// Unit of each series in [daily], keyed by the same names.
  final Map<String, String>? dailyUnits;
}
