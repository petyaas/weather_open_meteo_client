import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'satellite_daily.g.dart';

/// Daily satellite radiation aggregations.
@JsonSerializable()
class SatelliteDaily {
  const SatelliteDaily({
    required this.time,
    this.sunrise,
    this.sunset,
    this.daylightDuration,
    this.sunshineDuration,
    this.shortwaveRadiationSum,
  });

  factory SatelliteDaily.fromJson(Map<String, dynamic> json) =>
      _$SatelliteDailyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @NullableTimeListConverter()
  final List<DateTime?>? sunrise;

  @NullableTimeListConverter()
  final List<DateTime?>? sunset;

  @JsonKey(name: 'daylight_duration')
  final List<double?>? daylightDuration;

  @JsonKey(name: 'sunshine_duration')
  final List<double?>? sunshineDuration;

  @JsonKey(name: 'shortwave_radiation_sum')
  final List<double?>? shortwaveRadiationSum;

  Map<String, dynamic> toJson() => _$SatelliteDailyToJson(this);
}
