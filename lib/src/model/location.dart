import 'package:json_annotation/json_annotation.dart';

part 'location.g.dart';

/// A place returned by the geocoding API.
///
/// Only [id], [name], [latitude] and [longitude] are always present; the rest
/// depend on what the underlying gazetteer knows about the place.
@JsonSerializable()
class Location {
  const Location({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.elevation,
    this.country,
    this.countryCode,
    this.admin1,
    this.admin2,
    this.timezone,
    this.population,
    this.featureCode,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  /// Unique GeoNames id of the place.
  final int id;

  /// Name of the place in its local language.
  final String name;

  /// WGS84 latitude.
  final double latitude;

  /// WGS84 longitude.
  final double longitude;

  /// Elevation above sea level, in metres.
  final double? elevation;

  /// Country the place belongs to, e.g. `United Kingdom`.
  final String? country;

  /// ISO 3166-1 alpha-2 country code, e.g. `GB`.
  @JsonKey(name: 'country_code')
  final String? countryCode;

  /// First-level administrative division, e.g. `England`.
  final String? admin1;

  /// Second-level administrative division, e.g. `Greater London`.
  final String? admin2;

  /// IANA time zone of the place, e.g. `Europe/London`.
  final String? timezone;

  /// Number of inhabitants.
  final int? population;

  /// GeoNames feature code describing the kind of place, e.g. `PPLC` for a
  /// national capital.
  @JsonKey(name: 'feature_code')
  final String? featureCode;

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
