// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flood_daily_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FloodDailyUnits _$FloodDailyUnitsFromJson(Map<String, dynamic> json) =>
    FloodDailyUnits(
      time: json['time'] as String?,
      riverDischarge: json['river_discharge'] as String?,
      riverDischargeMean: json['river_discharge_mean'] as String?,
      riverDischargeMedian: json['river_discharge_median'] as String?,
      riverDischargeMax: json['river_discharge_max'] as String?,
      riverDischargeMin: json['river_discharge_min'] as String?,
      riverDischargeP25: json['river_discharge_p25'] as String?,
      riverDischargeP75: json['river_discharge_p75'] as String?,
    );

Map<String, dynamic> _$FloodDailyUnitsToJson(FloodDailyUnits instance) =>
    <String, dynamic>{
      'time': ?instance.time,
      'river_discharge': ?instance.riverDischarge,
      'river_discharge_mean': ?instance.riverDischargeMean,
      'river_discharge_median': ?instance.riverDischargeMedian,
      'river_discharge_max': ?instance.riverDischargeMax,
      'river_discharge_min': ?instance.riverDischargeMin,
      'river_discharge_p25': ?instance.riverDischargeP25,
      'river_discharge_p75': ?instance.riverDischargeP75,
    };
