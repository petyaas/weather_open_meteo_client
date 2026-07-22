/// Common IANA time zone names accepted by the `timezone` parameter.
///
/// Any name from the [tz database](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones)
/// is supported, so this is a convenience list rather than an exhaustive one —
/// pass any other zone as a plain string.
///
/// With [Timezone.auto] the coordinates are resolved to their local time zone
/// automatically. Timestamps are then returned as local time and daily data
/// starts at 00:00 local time.
abstract final class Timezone {
  static const String auto = 'auto';
  static const String gmt = 'GMT';
  static const String americaAnchorage = 'America/Anchorage';
  static const String americaChicago = 'America/Chicago';
  static const String americaDenver = 'America/Denver';
  static const String americaLosAngeles = 'America/Los_Angeles';
  static const String americaNewYork = 'America/New_York';
  static const String americaSaoPaulo = 'America/Sao_Paulo';
  static const String africaCairo = 'Africa/Cairo';
  static const String asiaAshgabat = 'Asia/Ashgabat';
  static const String asiaBangkok = 'Asia/Bangkok';
  static const String asiaTokyo = 'Asia/Tokyo';
  static const String australiaSydney = 'Australia/Sydney';
  static const String europeBerlin = 'Europe/Berlin';
  static const String europeLondon = 'Europe/London';
  static const String europeMoscow = 'Europe/Moscow';
  static const String pacificAuckland = 'Pacific/Auckland';
}
