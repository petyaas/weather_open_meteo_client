import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'air_quality_hourly.g.dart';

/// Hourly air quality series. Only requested variables are non-null.
@JsonSerializable()
class AirQualityHourly {
  const AirQualityHourly({
    required this.time,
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

  factory AirQualityHourly.fromJson(Map<String, dynamic> json) =>
      _$AirQualityHourlyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  final List<double?>? pm10;

  @JsonKey(name: 'pm2_5')
  final List<double?>? pm25;

  @JsonKey(name: 'carbon_monoxide')
  final List<double?>? carbonMonoxide;

  @JsonKey(name: 'nitrogen_dioxide')
  final List<double?>? nitrogenDioxide;

  @JsonKey(name: 'sulphur_dioxide')
  final List<double?>? sulphurDioxide;

  final List<double?>? ozone;

  @JsonKey(name: 'carbon_dioxide')
  final List<double?>? carbonDioxide;

  final List<double?>? ammonia;

  @JsonKey(name: 'aerosol_optical_depth')
  final List<double?>? aerosolOpticalDepth;

  final List<double?>? methane;

  final List<double?>? dust;

  @JsonKey(name: 'uv_index')
  final List<double?>? uvIndex;

  @JsonKey(name: 'uv_index_clear_sky')
  final List<double?>? uvIndexClearSky;

  @JsonKey(name: 'alder_pollen')
  final List<double?>? alderPollen;

  @JsonKey(name: 'birch_pollen')
  final List<double?>? birchPollen;

  @JsonKey(name: 'grass_pollen')
  final List<double?>? grassPollen;

  @JsonKey(name: 'mugwort_pollen')
  final List<double?>? mugwortPollen;

  @JsonKey(name: 'olive_pollen')
  final List<double?>? olivePollen;

  @JsonKey(name: 'ragweed_pollen')
  final List<double?>? ragweedPollen;

  @JsonKey(name: 'european_aqi')
  final List<int?>? europeanAqi;

  @JsonKey(name: 'european_aqi_pm2_5')
  final List<int?>? europeanAqiPm25;

  @JsonKey(name: 'european_aqi_pm10')
  final List<int?>? europeanAqiPm10;

  @JsonKey(name: 'european_aqi_nitrogen_dioxide')
  final List<int?>? europeanAqiNitrogenDioxide;

  @JsonKey(name: 'european_aqi_ozone')
  final List<int?>? europeanAqiOzone;

  @JsonKey(name: 'european_aqi_sulphur_dioxide')
  final List<int?>? europeanAqiSulphurDioxide;

  @JsonKey(name: 'us_aqi')
  final List<int?>? usAqi;

  @JsonKey(name: 'us_aqi_pm2_5')
  final List<int?>? usAqiPm25;

  @JsonKey(name: 'us_aqi_pm10')
  final List<int?>? usAqiPm10;

  @JsonKey(name: 'us_aqi_nitrogen_dioxide')
  final List<int?>? usAqiNitrogenDioxide;

  @JsonKey(name: 'us_aqi_ozone')
  final List<int?>? usAqiOzone;

  @JsonKey(name: 'us_aqi_sulphur_dioxide')
  final List<int?>? usAqiSulphurDioxide;

  @JsonKey(name: 'us_aqi_carbon_monoxide')
  final List<int?>? usAqiCarbonMonoxide;

  Map<String, dynamic> toJson() => _$AirQualityHourlyToJson(this);
}
