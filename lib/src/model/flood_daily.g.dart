// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flood_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FloodDaily _$FloodDailyFromJson(Map<String, dynamic> json) => FloodDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  riverDischarge:
      (json['river_discharge'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  riverDischargeMean:
      (json['river_discharge_mean'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  riverDischargeMedian:
      (json['river_discharge_median'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  riverDischargeMax:
      (json['river_discharge_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  riverDischargeMin:
      (json['river_discharge_min'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  riverDischargeP25:
      (json['river_discharge_p25'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  riverDischargeP75:
      (json['river_discharge_p75'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
);

Map<String, dynamic> _$FloodDailyToJson(FloodDaily instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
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
