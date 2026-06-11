import 'dart:convert';
import 'dart:developer' as developer;

import 'package:dio/dio.dart';

import '../c.dart';
import '../store.dart';
import 'plc_models.dart';

class PlcApiResult<T> {
  final bool success;
  final T? data;
  final String? message;
  final int? statusCode;

  PlcApiResult({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
  });
}

class PlcApi {
  static const String _tag = 'PlcApi';

  /// Best-effort pretty-print so logs are readable; falls back to toString().
  static String _stringify(Object? value) {
    if (value == null) return 'null';
    if (value is String) return value;
    try {
      return const JsonEncoder.withIndent('  ').convert(value);
    } catch (_) {
      return value.toString();
    }
  }

  static void _logRequest(String method, String url, {Object? body, Object? query}) {
    developer.log(
      '→ $method $url'
          '${query != null ? '\n  query: ${_stringify(query)}' : ''}'
          '${body != null ? '\n  payload: ${_stringify(body)}' : ''}',
      name: _tag,
    );
  }

  static void _logResponse(String method, String url, Response res) {
    developer.log(
      '← $method $url [${res.statusCode}]\n  body: ${_stringify(res.data)}',
      name: _tag,
    );
  }

  static void _logError(String method, String url, Object e, [StackTrace? st]) {
    if (e is DioException) {
      developer.log(
        '✗ $method $url [${e.response?.statusCode}] ${e.message}'
            '${e.response != null ? '\n  body: ${_stringify(e.response!.data)}' : ''}',
        name: _tag,
        error: e,
        stackTrace: st,
      );
    } else {
      developer.log('✗ $method $url $e', name: _tag, error: e, stackTrace: st);
    }
  }

  /// POST /v1/plc/sessions — submit a single PLC session.
  static Future<PlcApiResult<int>> submitSession(PlcSession session) async {
    final dio = Store.dioRun();
    final token = await Store.getToken();
    final options = Options(headers: {
      'authorization': 'Bearer $token',
      'accept': 'application/json',
      'content-type': 'application/json',
    });

    final url = '$BASE_URL/v1/plc/sessions';
    final payload = session.toApiPayload();
    _logRequest('POST', url, body: payload);

    try {
      final res = await dio.post(url, data: payload, options: options);
      _logResponse('POST', url, res);

      final body = res.data;
      if (body is Map && body['success'] == true) {
        final data = body['data'];
        int? id;
        String? message;
        if (data is Map) {
          if (data['session_id'] is int) id = data['session_id'] as int;
          if (data['session_id'] is String) {
            id = int.tryParse(data['session_id'].toString());
          }
          message = data['message']?.toString();
        }
        return PlcApiResult(
          success: true,
          data: id,
          message: message ?? 'Session submitted successfully.',
          statusCode: res.statusCode,
        );
      }
      return PlcApiResult(
        success: false,
        message: body is Map ? body['message']?.toString() : 'Submission failed',
        statusCode: res.statusCode,
      );
    } on DioException catch (e, st) {
      _logError('POST', url, e, st);
      return PlcApiResult(
        success: false,
        message: _readableDioError(e),
        statusCode: e.response?.statusCode,
      );
    } catch (e, st) {
      _logError('POST', url, e, st);
      return PlcApiResult(success: false, message: e.toString());
    }
  }

  /// GET /sessions/{schoolId} — fetch the submission history for a school.
  static Future<PlcApiResult<List<PlcRemoteSession>>> fetchHistory({
    required int schoolId,
    String? periodStart,
    String? periodEnd,
    int limit = 25,
    int offset = 0,
  }) async {
    final dio = Store.dioRun();
    final token = await Store.getToken();
    final options = Options(headers: {
      'authorization': 'Bearer $token',
      'accept': 'application/json',
    });

    final query = <String, dynamic>{
      'limit': limit,
      'offset': offset,
    };
    if (periodStart != null && periodStart.isNotEmpty) {
      query['period_start'] = periodStart;
    }
    if (periodEnd != null && periodEnd.isNotEmpty) {
      query['period_end'] = periodEnd;
    }

    final url = '$BASE_URL/sessions/$schoolId';
    _logRequest('GET', url, query: query);

    try {
      final res = await dio.get(
        url,
        queryParameters: query,
        options: options,
      );
      _logResponse('GET', url, res);

      final body = res.data;
      List<PlcRemoteSession> rows = [];
      if (body is Map && body['data'] is List) {
        rows = (body['data'] as List)
            .whereType<Map>()
            .map((e) => PlcRemoteSession.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      } else if (body is List) {
        rows = body
            .whereType<Map>()
            .map((e) => PlcRemoteSession.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
      return PlcApiResult(
        success: true,
        data: rows,
        statusCode: res.statusCode,
      );
    } on DioException catch (e, st) {
      _logError('GET', url, e, st);
      return PlcApiResult(
        success: false,
        message: _readableDioError(e),
        statusCode: e.response?.statusCode,
      );
    } catch (e, st) {
      _logError('GET', url, e, st);
      return PlcApiResult(success: false, message: e.toString());
    }
  }

  static String _readableDioError(DioException e) {
    if (e.response?.data is Map) {
      final m = e.response!.data as Map;
      final msg = m['message'] ?? m['error'];
      if (msg != null) return msg.toString();
    }
    return e.message ?? 'Network error';
  }
}