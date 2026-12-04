//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:mf_api_client/src/auth/api_key_auth.dart';
import 'package:mf_api_client/src/auth/basic_auth.dart';
import 'package:mf_api_client/src/auth/bearer_auth.dart';
import 'package:mf_api_client/src/auth/oauth.dart';
import 'package:mf_api_client/src/api/mf_admin_api.dart';
import 'package:mf_api_client/src/api/mf_attendance_api.dart';
import 'package:mf_api_client/src/api/mf_audit_api.dart';
import 'package:mf_api_client/src/api/mf_auth_api.dart';
import 'package:mf_api_client/src/api/mf_collections_api.dart';
import 'package:mf_api_client/src/api/mf_customers_api.dart';
import 'package:mf_api_client/src/api/mf_field_api.dart';
import 'package:mf_api_client/src/api/mf_loans_api.dart';
import 'package:mf_api_client/src/api/mf_location_api.dart';
import 'package:mf_api_client/src/api/mf_media_api.dart';
import 'package:mf_api_client/src/api/mf_notifications_api.dart';
import 'package:mf_api_client/src/api/mf_reports_api.dart';
import 'package:mf_api_client/src/api/mf_sync_api.dart';

class MfApiClient {
  static const String basePath = r'/api/v1';

  final Dio dio;
  MfApiClient({
    Dio? dio,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : 
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Get MfAdminApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfAdminApi getMfAdminApi() {
    return MfAdminApi(dio);
  }

  /// Get MfAttendanceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfAttendanceApi getMfAttendanceApi() {
    return MfAttendanceApi(dio);
  }

  /// Get MfAuditApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfAuditApi getMfAuditApi() {
    return MfAuditApi(dio);
  }

  /// Get MfAuthApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfAuthApi getMfAuthApi() {
    return MfAuthApi(dio);
  }

  /// Get MfCollectionsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfCollectionsApi getMfCollectionsApi() {
    return MfCollectionsApi(dio);
  }

  /// Get MfCustomersApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfCustomersApi getMfCustomersApi() {
    return MfCustomersApi(dio);
  }

  /// Get MfFieldApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfFieldApi getMfFieldApi() {
    return MfFieldApi(dio);
  }

  /// Get MfLoansApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfLoansApi getMfLoansApi() {
    return MfLoansApi(dio);
  }

  /// Get MfLocationApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfLocationApi getMfLocationApi() {
    return MfLocationApi(dio);
  }

  /// Get MfMediaApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfMediaApi getMfMediaApi() {
    return MfMediaApi(dio);
  }

  /// Get MfNotificationsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfNotificationsApi getMfNotificationsApi() {
    return MfNotificationsApi(dio);
  }

  /// Get MfReportsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfReportsApi getMfReportsApi() {
    return MfReportsApi(dio);
  }

  /// Get MfSyncApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MfSyncApi getMfSyncApi() {
    return MfSyncApi(dio);
  }
}
