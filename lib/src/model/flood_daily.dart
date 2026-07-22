import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'flood_daily.g.dart';

/// Daily river discharge series.
@JsonSerializable()
class FloodDaily {
  const FloodDaily({
    required this.time,
    this.riverDischarge,
    this.riverDischargeMean,
    this.riverDischargeMedian,
    this.riverDischargeMax,
    this.riverDischargeMin,
    this.riverDischargeP25,
    this.riverDischargeP75,
  });

  factory FloodDaily.fromJson(Map<String, dynamic> json) =>
      _$FloodDailyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'river_discharge')
  final List<double?>? riverDischarge;

  @JsonKey(name: 'river_discharge_mean')
  final List<double?>? riverDischargeMean;

  @JsonKey(name: 'river_discharge_median')
  final List<double?>? riverDischargeMedian;

  @JsonKey(name: 'river_discharge_max')
  final List<double?>? riverDischargeMax;

  @JsonKey(name: 'river_discharge_min')
  final List<double?>? riverDischargeMin;

  @JsonKey(name: 'river_discharge_p25')
  final List<double?>? riverDischargeP25;

  @JsonKey(name: 'river_discharge_p75')
  final List<double?>? riverDischargeP75;

  Map<String, dynamic> toJson() => _$FloodDailyToJson(this);
}
