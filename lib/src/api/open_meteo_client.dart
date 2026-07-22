import 'dart:convert';

import 'package:http/http.dart' as http;

import '../consts/api_param.dart';

/// Shared HTTP plumbing for every Open-Meteo endpoint.
///
/// Holds the client, performs the request, and maps transport failures,
/// non-200 responses and malformed bodies onto package exceptions. Subclasses
/// only build the query and parse the decoded JSON.
abstract class OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned [httpClient].
  OpenMeteoClient({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client(),
      _ownsClient = httpClient == null;

  final http.Client _httpClient;
  final bool _ownsClient;

  /// Closes the underlying [http.Client].
  ///
  /// A client passed to the constructor is left open — whoever created it owns
  /// its lifetime.
  void close() {
    if (_ownsClient) _httpClient.close();
  }

  /// Performs the request and decodes a JSON object.
  ///
  /// [onError] builds the exception for every failure mode so each endpoint can
  /// report its own type.
  Future<Map<String, dynamic>> getJson(
    Uri uri, {
    required Exception Function(String reason) onError,
  }) async {
    final http.Response response;
    try {
      response = await _httpClient.get(uri);
    } on Object catch (error) {
      throw onError('$error');
    }

    if (response.statusCode != 200) throw onError(reasonOf(response.body));

    final Object? decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException catch (error) {
      throw onError(error.message);
    }

    if (decoded is! Map<String, dynamic>) {
      throw onError('Expected a JSON object, got ${decoded.runtimeType}');
    }
    return decoded;
  }

  /// Pulls Open-Meteo's `reason` out of an error body, falling back to the raw
  /// body when it is not the documented error shape.
  static String reasonOf(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map && decoded['reason'] is String) {
        return decoded['reason'] as String;
      }
    } on FormatException {
      // Not JSON; fall through to the raw body.
    }
    return body;
  }

  /// Formats a date as the ISO8601 calendar date the API expects.
  static String formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  /// Joins enum values into the comma separated list the API expects.
  static String joinValues(Iterable<ApiParam> values) =>
      values.map((e) => e.value).join(',');
}
