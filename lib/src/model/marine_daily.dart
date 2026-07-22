import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'marine_daily.g.dart';

/// Daily marine aggregations. Only requested variables are non-null.
@JsonSerializable()
class MarineDaily {
  const MarineDaily({
    required this.time,
    this.waveHeightMax,
    this.waveDirectionDominant,
    this.wavePeriodMax,
    this.windWaveHeightMax,
    this.windWaveDirectionDominant,
    this.windWavePeriodMax,
    this.windWavePeakPeriodMax,
    this.swellWaveHeightMax,
    this.swellWaveDirectionDominant,
    this.swellWavePeriodMax,
    this.swellWavePeakPeriodMax,
  });

  factory MarineDaily.fromJson(Map<String, dynamic> json) =>
      _$MarineDailyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'wave_height_max')
  final List<double?>? waveHeightMax;

  @JsonKey(name: 'wave_direction_dominant')
  final List<double?>? waveDirectionDominant;

  @JsonKey(name: 'wave_period_max')
  final List<double?>? wavePeriodMax;

  @JsonKey(name: 'wind_wave_height_max')
  final List<double?>? windWaveHeightMax;

  @JsonKey(name: 'wind_wave_direction_dominant')
  final List<double?>? windWaveDirectionDominant;

  @JsonKey(name: 'wind_wave_period_max')
  final List<double?>? windWavePeriodMax;

  @JsonKey(name: 'wind_wave_peak_period_max')
  final List<double?>? windWavePeakPeriodMax;

  @JsonKey(name: 'swell_wave_height_max')
  final List<double?>? swellWaveHeightMax;

  @JsonKey(name: 'swell_wave_direction_dominant')
  final List<double?>? swellWaveDirectionDominant;

  @JsonKey(name: 'swell_wave_period_max')
  final List<double?>? swellWavePeriodMax;

  @JsonKey(name: 'swell_wave_peak_period_max')
  final List<double?>? swellWavePeakPeriodMax;

  Map<String, dynamic> toJson() => _$MarineDailyToJson(this);
}
