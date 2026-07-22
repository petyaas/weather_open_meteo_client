import 'package:json_annotation/json_annotation.dart';

part 'flood_daily_units.g.dart';

/// Units of each series in [FloodDaily].
@JsonSerializable()
class FloodDailyUnits {
  const FloodDailyUnits({
    this.time,
    this.riverDischarge,
    this.riverDischargeMean,
    this.riverDischargeMedian,
    this.riverDischargeMax,
    this.riverDischargeMin,
    this.riverDischargeP25,
    this.riverDischargeP75,
  });

  factory FloodDailyUnits.fromJson(Map<String, dynamic> json) =>
      _$FloodDailyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'river_discharge')
  final String? riverDischarge;

  @JsonKey(name: 'river_discharge_mean')
  final String? riverDischargeMean;

  @JsonKey(name: 'river_discharge_median')
  final String? riverDischargeMedian;

  @JsonKey(name: 'river_discharge_max')
  final String? riverDischargeMax;

  @JsonKey(name: 'river_discharge_min')
  final String? riverDischargeMin;

  @JsonKey(name: 'river_discharge_p25')
  final String? riverDischargeP25;

  @JsonKey(name: 'river_discharge_p75')
  final String? riverDischargeP75;

  Map<String, dynamic> toJson() => _$FloodDailyUnitsToJson(this);
}
