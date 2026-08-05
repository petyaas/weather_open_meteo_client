import '../consts/api_param.dart';
import 'converters.dart';

/// A block of ensemble series, indexed by [time].
///
/// Ensemble responses cannot be modelled as typed fields the way the other
/// endpoints are: the API returns one series per ensemble member, named
/// `<variable>_member01`, `_member02` and so on, and how many members come back
/// depends on the models requested — a single ICON request returns 40. Series
/// are therefore keyed by name, with [call], [member] and [members] providing
/// typed access.
class EnsembleSeries {
  const EnsembleSeries({required this.time, required this.series});

  /// Reads a block out of a decoded response body.
  factory EnsembleSeries.fromJson(Map<String, dynamic> json) {
    final series = <String, List<double?>>{};
    for (final entry in json.entries) {
      if (entry.key == 'time') continue;
      final value = entry.value;
      if (value is! List) continue;
      series[entry.key] = [
        for (final item in value) (item as num?)?.toDouble(),
      ];
    }
    return EnsembleSeries(
      time: const TimeListConverter().fromJson(json['time'] as List),
      series: series,
    );
  }

  /// Timestamps every series in this block is indexed by.
  final List<DateTime> time;

  /// Every series, keyed by its API name including any `_memberNN` suffix.
  final Map<String, List<double?>> series;

  /// The control run of [param] — the series without a member suffix.
  List<double?>? call(ApiParam param) => series[param.value];

  /// Ensemble member [number] of [param], counting from 1.
  ///
  /// Returns null if that member was not part of the response.
  List<double?>? member(ApiParam param, int number) =>
      series['${param.value}_member${number.toString().padLeft(2, '0')}'];

  /// Every member series of [param], in member order, excluding the control
  /// run returned by [call].
  List<List<double?>> members(ApiParam param) {
    final prefix = '${param.value}_member';
    final keys =
        series.keys.where((key) => key.startsWith(prefix)).toList()..sort();
    return [for (final key in keys) series[key]!];
  }

  /// How many members of [param] the response carries.
  int memberCount(ApiParam param) => members(param).length;
}

/// An ensemble forecast response for a single location.
class EnsembleResponse {
  const EnsembleResponse({
    required this.latitude,
    required this.longitude,
    this.generationTimeMs,
    this.utcOffsetSeconds,
    this.timezone,
    this.timezoneAbbreviation,
    this.elevation,
    this.hourly,
    this.hourlyUnits,
  });

  factory EnsembleResponse.fromJson(Map<String, dynamic> json) {
    final hourly = json['hourly'];
    final units = json['hourly_units'];
    return EnsembleResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      generationTimeMs: (json['generationtime_ms'] as num?)?.toDouble(),
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
      timezone: json['timezone'] as String?,
      timezoneAbbreviation: json['timezone_abbreviation'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
      hourly:
          hourly is Map<String, dynamic>
              ? EnsembleSeries.fromJson(hourly)
              : null,
      hourlyUnits:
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

  /// Hourly series, when `hourly:` was requested.
  final EnsembleSeries? hourly;

  /// Unit of each series in [hourly], keyed by the same names.
  final Map<String, String>? hourlyUnits;
}
