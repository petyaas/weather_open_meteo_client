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
      if (instance.time case final value?) 'time': value,
      if (instance.riverDischarge case final value?) 'river_discharge': value,
      if (instance.riverDischargeMean case final value?)
        'river_discharge_mean': value,
      if (instance.riverDischargeMedian case final value?)
        'river_discharge_median': value,
      if (instance.riverDischargeMax case final value?)
        'river_discharge_max': value,
      if (instance.riverDischargeMin case final value?)
        'river_discharge_min': value,
      if (instance.riverDischargeP25 case final value?)
        'river_discharge_p25': value,
      if (instance.riverDischargeP75 case final value?)
        'river_discharge_p75': value,
    };
