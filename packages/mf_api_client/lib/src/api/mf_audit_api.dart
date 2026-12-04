//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:mf_api_client/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:mf_api_client/src/model/mf_audit200_response.dart';
import 'package:mf_api_client/src/model/problem.dart';

class MfAuditApi {

  final Dio _dio;

  const MfAuditApi(this._dio);

  /// MF audit log
  /// Permission: &#x60;mf.audit.view&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [actorId] 
  /// * [action] 
  /// * [entity] 
  /// * [entityId] 
  /// * [from] - Inclusive Asia/Dhaka business date (YYYY-MM-DD). Added to GET /inbox and GET /activity in 1.45.0; a value after `to` is 400
  /// * [to] - Inclusive Asia/Dhaka business date (YYYY-MM-DD). Added to GET /inbox and GET /activity in 1.45.0
  /// * [cursor] 
  /// * [limit] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfAudit200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfAudit200Response>> mfAudit({ 
    String? actorId,
    String? action,
    String? entity,
    String? entityId,
    DateTime? from,
    DateTime? to,
    String? cursor,
    int? limit = 25,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/audit';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (actorId != null) r'actorId': actorId,
      if (action != null) r'action': action,
      if (entity != null) r'entity': entity,
      if (entityId != null) r'entityId': entityId,
      if (from != null) r'from': from,
      if (to != null) r'to': to,
      if (cursor != null) r'cursor': cursor,
      if (limit != null) r'limit': limit,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfAudit200Response? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfAudit200Response, MfAudit200Response>(rawData, 'MfAudit200Response', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfAudit200Response>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
