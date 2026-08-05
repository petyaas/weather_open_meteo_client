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
      if (instance.time case final value?) 'time': value,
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
