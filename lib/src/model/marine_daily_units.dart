import 'package:json_annotation/json_annotation.dart';

part 'marine_daily_units.g.dart';

/// Units of each series in [MarineDaily].
@JsonSerializable()
class MarineDailyUnits {
  const MarineDailyUnits({
    this.time,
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

  factory MarineDailyUnits.fromJson(Map<String, dynamic> json) =>
      _$MarineDailyUnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'wave_height_max')
  final String? waveHeightMax;

  @JsonKey(name: 'wave_direction_dominant')
  final String? waveDirectionDominant;

  @JsonKey(name: 'wave_period_max')
  final String? wavePeriodMax;

  @JsonKey(name: 'wind_wave_height_max')
  final String? windWaveHeightMax;

  @JsonKey(name: 'wind_wave_direction_dominant')
  final String? windWaveDirectionDominant;

  @JsonKey(name: 'wind_wave_period_max')
  final String? windWavePeriodMax;

  @JsonKey(name: 'wind_wave_peak_period_max')
  final String? windWavePeakPeriodMax;

  @JsonKey(name: 'swell_wave_height_max')
  final String? swellWaveHeightMax;

  @JsonKey(name: 'swell_wave_direction_dominant')
  final String? swellWaveDirectionDominant;

  @JsonKey(name: 'swell_wave_period_max')
  final String? swellWavePeriodMax;

  @JsonKey(name: 'swell_wave_peak_period_max')
  final String? swellWavePeakPeriodMax;

  Map<String, dynamic> toJson() => _$MarineDailyUnitsToJson(this);
}
