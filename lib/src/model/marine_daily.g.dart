// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineDaily _$MarineDailyFromJson(Map<String, dynamic> json) => MarineDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  waveHeightMax:
      (json['wave_height_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  waveDirectionDominant:
      (json['wave_direction_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  wavePeriodMax:
      (json['wave_period_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWaveHeightMax:
      (json['wind_wave_height_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWaveDirectionDominant:
      (json['wind_wave_direction_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWavePeriodMax:
      (json['wind_wave_period_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWavePeakPeriodMax:
      (json['wind_wave_peak_period_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWaveHeightMax:
      (json['swell_wave_height_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWaveDirectionDominant:
      (json['swell_wave_direction_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWavePeriodMax:
      (json['swell_wave_period_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWavePeakPeriodMax:
      (json['swell_wave_peak_period_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
);

Map<String, dynamic> _$MarineDailyToJson(MarineDaily instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      if (instance.waveHeightMax case final value?) 'wave_height_max': value,
      if (instance.waveDirectionDominant case final value?)
        'wave_direction_dominant': value,
      if (instance.wavePeriodMax case final value?) 'wave_period_max': value,
      if (instance.windWaveHeightMax case final value?)
        'wind_wave_height_max': value,
      if (instance.windWaveDirectionDominant case final value?)
        'wind_wave_direction_dominant': value,
      if (instance.windWavePeriodMax case final value?)
        'wind_wave_period_max': value,
      if (instance.windWavePeakPeriodMax case final value?)
        'wind_wave_peak_period_max': value,
      if (instance.swellWaveHeightMax case final value?)
        'swell_wave_height_max': value,
      if (instance.swellWaveDirectionDominant case final value?)
        'swell_wave_direction_dominant': value,
      if (instance.swellWavePeriodMax case final value?)
        'swell_wave_period_max': value,
      if (instance.swellWavePeakPeriodMax case final value?)
        'swell_wave_peak_period_max': value,
    };
