import 'package:json_annotation/json_annotation.dart';

part 'satellite_daily_units.g.dart';

/// Units of each series in [SatelliteDaily].
@JsonSerializable()
class SatelliteDailyUnits {
  const SatelliteDailyUnits({
    this.time,
    this.sunrise,
    this.sunset,
    this.daylightDuration,
    this.sunshineDuration,
    this.shortwaveRadiationSum,
  });

  factory SatelliteDailyUnits.fromJson(Map<String, dynamic> json) =>
      _$SatelliteDailyUnitsFromJson(json);

  final String? time;

  final String? sunrise;

  final String? sunset;

  @JsonKey(name: 'daylight_duration')
  final String? daylightDuration;

  @JsonKey(name: 'sunshine_duration')
  final String? sunshineDuration;

  @JsonKey(name: 'shortwave_radiation_sum')
  final String? shortwaveRadiationSum;

  Map<String, dynamic> toJson() => _$SatelliteDailyUnitsToJson(this);
}
