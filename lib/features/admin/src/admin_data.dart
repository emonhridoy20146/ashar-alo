import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_models.dart';
import '../../../core/api/field_api.dart';
import '../../../core/providers.dart';

enum AdminError { offline, forbidden, failed }

/// The answer of one online read: the rows, or why there are none. Never cached (ADR-MF-011).
class AdminResult<T> {
  const AdminResult.ok(this.data) : error = null;
  const AdminResult.err(this.error) : data = null;
  final T? data;
  final AdminError? error;
}

/// Office reads and decisions. Each call is one request; a failure is told, never hidden.
class AdminService {
  AdminService(this._ref);
  final Ref _ref;
  FieldApi get _api => _ref.read(fieldApiProvider);

  Future<AdminResult<T>> _run<T>(Future<T> Function() f) async {
    try {
      return AdminResult.ok(await f());
    } on ApiException catch (e) {
      return AdminResult.err(e.isNetwork ? AdminError.offline : (e.statusCode == 403 ? AdminError.forbidden : AdminError.failed));
    }
  }

  Future<AdminResult<Json>> overview() => _run(_api.adminOverview);
  Future<AdminResult<List<Json>>> inbox() => _run(_api.adminInbox);
  Future<AdminResult<Json>> resolveInbox(String id) => _run(() => _api.adminInboxResolve(id));
  Future<AdminResult<List<Json>>> onDuty() => _run(_api.adminOnDuty);
  Future<AdminResult<List<Json>>> brokenPromises() => _run(_api.adminBrokenPromises);
  Future<AdminResult<List<Json>>> pendingPins() => _run(_api.adminPendingPins);
  Future<AdminResult<Json>> decidePin(String id, {required bool approve, String? reason}) => _run(() => _api.adminPinDecision(id, approve: approve, reason: reason));
}

final adminServiceProvider = Provider<AdminService>(AdminService.new);
