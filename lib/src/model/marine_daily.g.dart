// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineDaily _$MarineDailyFromJson(Map<String, dynamic> json) => MarineDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  waveHeightMax: (json['wave_height_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  waveDirectionDominant: (json['wave_direction_dominant'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  wavePeriodMax: (json['wave_period_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWaveHeightMax: (json['wind_wave_height_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWaveDirectionDominant:
      (json['wind_wave_direction_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWavePeriodMax: (json['wind_wave_period_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWavePeakPeriodMax: (json['wind_wave_peak_period_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWaveHeightMax: (json['swell_wave_height_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWaveDirectionDominant:
      (json['swell_wave_direction_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWavePeriodMax: (json['swell_wave_period_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWavePeakPeriodMax: (json['swell_wave_peak_period_max'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$MarineDailyToJson(MarineDaily instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'wave_height_max': ?instance.waveHeightMax,
      'wave_direction_dominant': ?instance.waveDirectionDominant,
      'wave_period_max': ?instance.wavePeriodMax,
      'wind_wave_height_max': ?instance.windWaveHeightMax,
      'wind_wave_direction_dominant': ?instance.windWaveDirectionDominant,
      'wind_wave_period_max': ?instance.windWavePeriodMax,
      'wind_wave_peak_period_max': ?instance.windWavePeakPeriodMax,
      'swell_wave_height_max': ?instance.swellWaveHeightMax,
      'swell_wave_direction_dominant': ?instance.swellWaveDirectionDominant,
      'swell_wave_period_max': ?instance.swellWavePeriodMax,
      'swell_wave_peak_period_max': ?instance.swellWavePeakPeriodMax,
    };
