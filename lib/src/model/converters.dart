import 'package:json_annotation/json_annotation.dart';

/// Decodes an Open-Meteo timestamp into a [DateTime].
///
/// The API emits either an ISO8601 string or, when `timeformat=unixtime` was
/// requested, epoch seconds — this accepts both so the model type does not
/// depend on the requested `TimeFormat`.
///
/// Unix timestamps are always GMT+0 and are decoded as UTC. ISO8601 timestamps
/// are local to the requested timezone and are decoded as-is, without a
/// timezone offset attached.
class TimeConverter implements JsonConverter<DateTime, Object> {
  const TimeConverter();

  @override
  DateTime fromJson(Object json) => switch (json) {
    final int seconds => DateTime.fromMillisecondsSinceEpoch(
      seconds * 1000,
      isUtc: true,
    ),
    final String iso => DateTime.parse(iso),
    _ => throw FormatException('Unsupported timestamp', json),
  };

  @override
  Object toJson(DateTime object) => object.toIso8601String();
}

/// [TimeConverter] for series that may contain nulls, such as sunrise and
/// sunset on days where neither occurs.
class NullableTimeConverter implements JsonConverter<DateTime?, Object?> {
  const NullableTimeConverter();

  @override
  DateTime? fromJson(Object? json) =>
      json == null ? null : const TimeConverter().fromJson(json);

  @override
  Object? toJson(DateTime? object) => object?.toIso8601String();
}

/// [TimeConverter] applied to a whole series of timestamps.
class TimeListConverter
    implements JsonConverter<List<DateTime>, List<Object?>> {
  const TimeListConverter();

  @override
  List<DateTime> fromJson(List<Object?> json) =>
      json.map((e) => const TimeConverter().fromJson(e!)).toList();

  @override
  List<Object?> toJson(List<DateTime> object) =>
      object.map((e) => e.toIso8601String()).toList();
}

/// [TimeListConverter] for series whose entries may be null.
class NullableTimeListConverter
    implements JsonConverter<List<DateTime?>?, List<Object?>?> {
  const NullableTimeListConverter();

  @override
  List<DateTime?>? fromJson(List<Object?>? json) =>
      json?.map(const NullableTimeConverter().fromJson).toList();

  @override
  List<Object?>? toJson(List<DateTime?>? object) =>
      object?.map((e) => e?.toIso8601String()).toList();
}
