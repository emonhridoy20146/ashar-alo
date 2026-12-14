//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:mf_api_client/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:mf_api_client/src/model/mf_assignee.dart';
import 'package:mf_api_client/src/model/mf_bulk_assign.dart';
import 'package:mf_api_client/src/model/mf_customer.dart';
import 'package:mf_api_client/src/model/mf_customer_close.dart';
import 'package:mf_api_client/src/model/mf_customer_create.dart';
import 'package:mf_api_client/src/model/mf_customer_history200_response.dart';
import 'package:mf_api_client/src/model/mf_customer_page.dart';
import 'package:mf_api_client/src/model/mf_customer_patch.dart';
import 'package:mf_api_client/src/model/mf_customer_phones_add200_response.dart';
import 'package:mf_api_client/src/model/mf_customer_timeline200_response.dart';
import 'package:mf_api_client/src/model/mf_duplicates_check.dart';
import 'package:mf_api_client/src/model/mf_duplicates_result.dart';
import 'package:mf_api_client/src/model/mf_export_request.dart';
import 'package:mf_api_client/src/model/mf_job.dart';
import 'package:mf_api_client/src/model/mf_map_pins.dart';
import 'package:mf_api_client/src/model/mf_phones_write.dart';
import 'package:mf_api_client/src/model/mf_place.dart';
import 'package:mf_api_client/src/model/mf_place_create.dart';
import 'package:mf_api_client/src/model/mf_place_patch.dart';
import 'package:mf_api_client/src/model/mf_places200_response.dart';
import 'package:mf_api_client/src/model/mf_reason_required.dart';
import 'package:mf_api_client/src/model/mf_transfer.dart';
import 'package:mf_api_client/src/model/pay_state.dart';
import 'package:mf_api_client/src/model/problem.dart';

class MfCustomersApi {

  final Dio _dio;

  const MfCustomersApi(this._dio);

  /// Bulk assign
  /// Permission: &#x60;mf.customer.edit&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [mfBulkAssign] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> mfCustomerAssignBulk({ 
    required MfBulkAssign mfBulkAssign,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/assign';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfBulkAssign);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Set the assignee
  /// Permission: &#x60;mf.customer.edit&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfAssignee] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerAssignee({ 
    required String id,
    required MfAssignee mfAssignee,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/assignee'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PUT',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfAssignee);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// Close a customer
  /// Permission: &#x60;mf.customer.edit&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfCustomerClose] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerClose({ 
    required String id,
    required MfCustomerClose mfCustomerClose,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/close'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfCustomerClose);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// Create a customer with a first loan (409 NID_DUPLICATE)
  /// Permission: &#x60;mf.customer.create&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [idempotencyKey] 
  /// * [mfCustomerCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerCreate({ 
    required String idempotencyKey,
    required MfCustomerCreate mfCustomerCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfCustomerCreate);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// Check NID and phone duplicates
  /// Permission: &#x60;mf.customer.create&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [mfDuplicatesCheck] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfDuplicatesResult] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfDuplicatesResult>> mfCustomerDuplicates({ 
    required MfDuplicatesCheck mfDuplicatesCheck,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/duplicates-check';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfDuplicatesCheck);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfDuplicatesResult? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfDuplicatesResult, MfDuplicatesResult>(rawData, 'MfDuplicatesResult', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfDuplicatesResult>(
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

  /// Customer detail (full NID only with mf.customer.nid.view; viewing is audited)
  /// Permission: &#x60;mf.customer.view&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerGet({ 
    required String id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// Field change history
  /// Permission: &#x60;mf.customer.view&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomerHistory200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomerHistory200Response>> mfCustomerHistory({ 
    required String id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/history'.replaceAll('{' r'id' '}', id.toString());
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomerHistory200Response? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomerHistory200Response, MfCustomerHistory200Response>(rawData, 'MfCustomerHistory200Response', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomerHistory200Response>(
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

  /// Edit a customer
  /// Permission: &#x60;mf.customer.edit&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfCustomerPatch] 
  /// * [ifMatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerPatch({ 
    required String id,
    required MfCustomerPatch mfCustomerPatch,
    String? ifMatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        if (ifMatch != null) r'If-Match': ifMatch,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfCustomerPatch);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// Remove a phone number
  /// Permission: &#x60;mf.customer.phone.manage&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [number] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomerPhonesAdd200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomerPhonesAdd200Response>> mfCustomerPhoneDelete({ 
    required String id,
    required String number,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/phones/{number}'.replaceAll('{' r'id' '}', id.toString()).replaceAll('{' r'number' '}', number.toString());
    final _options = Options(
      method: r'DELETE',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomerPhonesAdd200Response? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomerPhonesAdd200Response, MfCustomerPhonesAdd200Response>(rawData, 'MfCustomerPhonesAdd200Response', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomerPhonesAdd200Response>(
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

  /// Add phone numbers
  /// Permission: &#x60;mf.customer.phone.manage&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfPhonesWrite] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomerPhonesAdd200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomerPhonesAdd200Response>> mfCustomerPhonesAdd({ 
    required String id,
    required MfPhonesWrite mfPhonesWrite,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/phones'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfPhonesWrite);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomerPhonesAdd200Response? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomerPhonesAdd200Response, MfCustomerPhonesAdd200Response>(rawData, 'MfCustomerPhonesAdd200Response', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomerPhonesAdd200Response>(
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

  /// Reopen a customer
  /// Permission: &#x60;mf.customer.edit&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfReasonRequired] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerReopen({ 
    required String id,
    required MfReasonRequired mfReasonRequired,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/reopen'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfReasonRequired);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// Customer timeline
  /// Permission: &#x60;mf.customer.view&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [cursor] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomerTimeline200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomerTimeline200Response>> mfCustomerTimeline({ 
    required String id,
    String? cursor,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/timeline'.replaceAll('{' r'id' '}', id.toString());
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
      if (cursor != null) r'cursor': cursor,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomerTimeline200Response? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomerTimeline200Response, MfCustomerTimeline200Response>(rawData, 'MfCustomerTimeline200Response', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomerTimeline200Response>(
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

  /// Transfer to another branch
  /// Permission: &#x60;mf.customer.edit&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfTransfer] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomer] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomer>> mfCustomerTransfer({ 
    required String id,
    required MfTransfer mfTransfer,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/{id}/transfer'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfTransfer);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomer? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomer, MfCustomer>(rawData, 'MfCustomer', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomer>(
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

  /// List customers in scope with filters (several samities, none &#x3D; no samity)
  /// Permission: &#x60;mf.customer.view&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [branchId] 
  /// * [cursor] 
  /// * [limit] 
  /// * [samityId] - Samity id(s), comma separated; `none` = members without a samity. `q` also matches the samity code.
  /// * [status] 
  /// * [payState] - Added in 1.14.0 (FR-CUS-012). Pin colours, combined with OR; other parameters narrow with AND
  /// * [dueToday] 
  /// * [overdue] 
  /// * [maturedUnpaid] 
  /// * [promisedToday] 
  /// * [brokenPromise] 
  /// * [noLocation] 
  /// * [paidThisMonth] - Added in 1.29.0 (FR-CUS-019). `yes` = paid something in the current Asia/Dhaka month: an ERP payment dated this month (removed ones left out; since 1.53.0 also payments to a returned invoice, FR-CUS-024) or a field collection of this month still waiting for the ERP; `no` = neither. The same two sources as the row's `activity.paidPoisha` / `activity.pendingPoisha`, so the filter agrees with the row's money mark. Narrows with AND like the other parameters
  /// * [assigneeId] 
  /// * [q] 
  /// * [near] 
  /// * [sort] 
  /// * [offset] 
  /// * [includeTotal] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfCustomerPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfCustomerPage>> mfCustomers({ 
    String? branchId,
    String? cursor,
    int? limit = 25,
    String? samityId,
    String? status,
    List<PayState>? payState,
    bool? dueToday,
    bool? overdue,
    bool? maturedUnpaid,
    bool? promisedToday,
    bool? brokenPromise,
    bool? noLocation,
    String? paidThisMonth,
    String? assigneeId,
    String? q,
    String? near,
    String? sort,
    int? offset,
    bool? includeTotal,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers';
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
      if (branchId != null) r'branchId': branchId,
      if (cursor != null) r'cursor': cursor,
      if (limit != null) r'limit': limit,
      if (samityId != null) r'samityId': samityId,
      if (status != null) r'status': status,
      if (payState != null) r'payState': payState,
      if (dueToday != null) r'dueToday': dueToday,
      if (overdue != null) r'overdue': overdue,
      if (maturedUnpaid != null) r'maturedUnpaid': maturedUnpaid,
      if (promisedToday != null) r'promisedToday': promisedToday,
      if (brokenPromise != null) r'brokenPromise': brokenPromise,
      if (noLocation != null) r'noLocation': noLocation,
      if (paidThisMonth != null) r'paidThisMonth': paidThisMonth,
      if (assigneeId != null) r'assigneeId': assigneeId,
      if (q != null) r'q': q,
      if (near != null) r'near': near,
      if (sort != null) r'sort': sort,
      if (offset != null) r'offset': offset,
      if (includeTotal != null) r'includeTotal': includeTotal,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfCustomerPage? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfCustomerPage, MfCustomerPage>(rawData, 'MfCustomerPage', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfCustomerPage>(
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

  /// Map pins
  /// Permission: &#x60;mf.customer.view&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [bbox] 
  /// * [branchId] 
  /// * [payState] - Added in 1.14.0 (FR-CUS-012). Pin colours, combined with OR; other parameters narrow with AND
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfMapPins] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfMapPins>> mfCustomersMap({ 
    String? bbox,
    String? branchId,
    List<PayState>? payState,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/customers/map';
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
      if (bbox != null) r'bbox': bbox,
      if (branchId != null) r'branchId': branchId,
      if (payState != null) r'payState': payState,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfMapPins? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfMapPins, MfMapPins>(rawData, 'MfMapPins', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfMapPins>(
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

  /// Request an export
  /// Permission: &#x60;mf.customer.export / mf.report.export&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [mfExportRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfJob>> mfExportCreate({ 
    required MfExportRequest mfExportRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/exports';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfExportRequest);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfJob? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfJob, MfJob>(rawData, 'MfJob', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfJob>(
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

  /// Export status
  /// Permission: &#x60;mf.customer.export / mf.report.export&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfJob>> mfExportGet({ 
    required String id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/exports/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfJob? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfJob, MfJob>(rawData, 'MfJob', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfJob>(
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

  /// Commit a validated import
  /// Permission: &#x60;mf.customer.import&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfJob>> mfImportCommit({ 
    required String id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/imports/{id}/commit'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfJob? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfJob, MfJob>(rawData, 'MfJob', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfJob>(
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

  /// Upload a customer import (XLSX/CSV; proposed FR-MF-050)
  /// Permission: &#x60;mf.customer.import&#x60;. multipart/form-data with a file part. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfJob>> mfImportCreate({ 
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/imports';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfJob? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfJob, MfJob>(rawData, 'MfJob', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfJob>(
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

  /// Import status and validation result
  /// Permission: &#x60;mf.customer.import&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfJob>> mfImportGet({ 
    required String id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/imports/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfJob? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfJob, MfJob>(rawData, 'MfJob', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfJob>(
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

  /// Add a place
  /// Permission: &#x60;mf.place.create&#x60;. &#x60;clientId&#x60; makes a retry a replay (200). Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [mfPlaceCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfPlace] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfPlace>> mfPlaceCreate({ 
    required MfPlaceCreate mfPlaceCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/places';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfPlaceCreate);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfPlace? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfPlace, MfPlace>(rawData, 'MfPlace', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfPlace>(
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

  /// Remove a place
  /// Permission: &#x60;mf.place.manage&#x60;. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [reason] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> mfPlaceDelete({ 
    required String id,
    String? reason,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/places/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'DELETE',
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
      if (reason != null) r'reason': reason,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Edit a place
  /// Permission: &#x60;mf.place.create&#x60; for your own place (name, note, icon); &#x60;mf.place.manage&#x60; for any place and for moving it. Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [id] 
  /// * [mfPlacePatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfPlace] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfPlace>> mfPlacePatch({ 
    required String id,
    required MfPlacePatch mfPlacePatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/places/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(mfPlacePatch);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfPlace? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfPlace, MfPlace>(rawData, 'MfPlace', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfPlace>(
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

  /// Places on the map
  /// Permission: &#x60;mf.place.view&#x60;. Ashar Alo&#39;s own places (&#x60;source: mf&#x60;) and the places Howlader staff set (&#x60;source: howlader&#x60;, read only; owner decision 2026-12-05). Gated by &#x60;module.microfinance&#x60; (403 FEATURE_DISABLED when off). MF token required (&#x60;aud: mf&#x60;); a Howlader token answers 401 TOKEN_AUDIENCE_MISMATCH.
  ///
  /// Parameters:
  /// * [q] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MfPlaces200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MfPlaces200Response>> mfPlaces({ 
    String? q,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/mf/places';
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
      if (q != null) r'q': q,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MfPlaces200Response? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MfPlaces200Response, MfPlaces200Response>(rawData, 'MfPlaces200Response', growable: true);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MfPlaces200Response>(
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
