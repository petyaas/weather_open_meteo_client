// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flood_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FloodDaily _$FloodDailyFromJson(Map<String, dynamic> json) => FloodDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  riverDischarge: (json['river_discharge'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  riverDischargeMean: (json['river_discharge_mean'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  riverDischargeMedian: (json['river_discharge_median'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  riverDischargeMax: (json['river_discharge_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  riverDischargeMin: (json['river_discharge_min'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  riverDischargeP25: (json['river_discharge_p25'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  riverDischargeP75: (json['river_discharge_p75'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$FloodDailyToJson(FloodDaily instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'river_discharge': ?instance.riverDischarge,
      'river_discharge_mean': ?instance.riverDischargeMean,
      'river_discharge_median': ?instance.riverDischargeMedian,
      'river_discharge_max': ?instance.riverDischargeMax,
      'river_discharge_min': ?instance.riverDischargeMin,
      'river_discharge_p25': ?instance.riverDischargeP25,
      'river_discharge_p75': ?instance.riverDischargeP75,
    };
