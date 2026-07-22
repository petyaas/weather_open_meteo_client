import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'air_quality_current.g.dart';

/// Current air quality. Only requested variables are non-null.
@JsonSerializable()
class AirQualityCurrent {
  const AirQualityCurrent({
    required this.time,
    this.interval,
    this.pm10,
    this.pm25,
    this.carbonMonoxide,
    this.nitrogenDioxide,
    this.sulphurDioxide,
    this.ozone,
    this.carbonDioxide,
    this.ammonia,
    this.aerosolOpticalDepth,
    this.methane,
    this.dust,
    this.uvIndex,
    this.uvIndexClearSky,
    this.alderPollen,
    this.birchPollen,
    this.grassPollen,
    this.mugwortPollen,
    this.olivePollen,
    this.ragweedPollen,
    this.europeanAqi,
    this.europeanAqiPm25,
    this.europeanAqiPm10,
    this.europeanAqiNitrogenDioxide,
    this.europeanAqiOzone,
    this.europeanAqiSulphurDioxide,
    this.usAqi,
    this.usAqiPm25,
    this.usAqiPm10,
    this.usAqiNitrogenDioxide,
    this.usAqiOzone,
    this.usAqiSulphurDioxide,
    this.usAqiCarbonMonoxide,
  });

  factory AirQualityCurrent.fromJson(Map<String, dynamic> json) =>
      _$AirQualityCurrentFromJson(json);

  /// Timestamp these values were measured at.
  @TimeConverter()
  final DateTime time;

  /// Length of the averaging interval, in seconds.
  final int? interval;

  final double? pm10;

  @JsonKey(name: 'pm2_5')
  final double? pm25;

  @JsonKey(name: 'carbon_monoxide')
  final double? carbonMonoxide;

  @JsonKey(name: 'nitrogen_dioxide')
  final double? nitrogenDioxide;

  @JsonKey(name: 'sulphur_dioxide')
  final double? sulphurDioxide;

  final double? ozone;

  @JsonKey(name: 'carbon_dioxide')
  final double? carbonDioxide;

  final double? ammonia;

  @JsonKey(name: 'aerosol_optical_depth')
  final double? aerosolOpticalDepth;

  final double? methane;

  final double? dust;

  @JsonKey(name: 'uv_index')
  final double? uvIndex;

  @JsonKey(name: 'uv_index_clear_sky')
  final double? uvIndexClearSky;

  @JsonKey(name: 'alder_pollen')
  final double? alderPollen;

  @JsonKey(name: 'birch_pollen')
  final double? birchPollen;

  @JsonKey(name: 'grass_pollen')
  final double? grassPollen;

  @JsonKey(name: 'mugwort_pollen')
  final double? mugwortPollen;

  @JsonKey(name: 'olive_pollen')
  final double? olivePollen;

  @JsonKey(name: 'ragweed_pollen')
  final double? ragweedPollen;

  @JsonKey(name: 'european_aqi')
  final int? europeanAqi;

  @JsonKey(name: 'european_aqi_pm2_5')
  final int? europeanAqiPm25;

  @JsonKey(name: 'european_aqi_pm10')
  final int? europeanAqiPm10;

  @JsonKey(name: 'european_aqi_nitrogen_dioxide')
  final int? europeanAqiNitrogenDioxide;

  @JsonKey(name: 'european_aqi_ozone')
  final int? europeanAqiOzone;

  @JsonKey(name: 'european_aqi_sulphur_dioxide')
  final int? europeanAqiSulphurDioxide;

  @JsonKey(name: 'us_aqi')
  final int? usAqi;

  @JsonKey(name: 'us_aqi_pm2_5')
  final int? usAqiPm25;

  @JsonKey(name: 'us_aqi_pm10')
  final int? usAqiPm10;

  @JsonKey(name: 'us_aqi_nitrogen_dioxide')
  final int? usAqiNitrogenDioxide;

  @JsonKey(name: 'us_aqi_ozone')
  final int? usAqiOzone;

  @JsonKey(name: 'us_aqi_sulphur_dioxide')
  final int? usAqiSulphurDioxide;

  @JsonKey(name: 'us_aqi_carbon_monoxide')
  final int? usAqiCarbonMonoxide;

  Map<String, dynamic> toJson() => _$AirQualityCurrentToJson(this);
}
