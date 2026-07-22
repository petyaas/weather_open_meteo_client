// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_daily_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineDailyUnits _$MarineDailyUnitsFromJson(
  Map<String, dynamic> json,
) => MarineDailyUnits(
  time: json['time'] as String?,
  waveHeightMax: json['wave_height_max'] as String?,
  waveDirectionDominant: json['wave_direction_dominant'] as String?,
  wavePeriodMax: json['wave_period_max'] as String?,
  windWaveHeightMax: json['wind_wave_height_max'] as String?,
  windWaveDirectionDominant: json['wind_wave_direction_dominant'] as String?,
  windWavePeriodMax: json['wind_wave_period_max'] as String?,
  windWavePeakPeriodMax: json['wind_wave_peak_period_max'] as String?,
  swellWaveHeightMax: json['swell_wave_height_max'] as String?,
  swellWaveDirectionDominant: json['swell_wave_direction_dominant'] as String?,
  swellWavePeriodMax: json['swell_wave_period_max'] as String?,
  swellWavePeakPeriodMax: json['swell_wave_peak_period_max'] as String?,
);

Map<String, dynamic> _$MarineDailyUnitsToJson(MarineDailyUnits instance) =>
    <String, dynamic>{
      'time': ?instance.time,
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
