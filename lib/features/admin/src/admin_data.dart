import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_models.dart';
import '../../../core/api/field_api.dart';
import '../../../core/providers.dart';

/// Why an office read or decision gave nothing: no network, not allowed (403), gone or out of scope (404: decided
/// by someone else, or a member outside the user's branches), or any other failure.
enum AdminError { offline, forbidden, notFound, failed }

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
      return AdminResult.err(switch (e) {
        _ when e.isNetwork => AdminError.offline,
        _ when e.statusCode == 403 => AdminError.forbidden,
        _ when e.statusCode == 404 => AdminError.notFound,
        _ => AdminError.failed,
      });
    }
  }

  Future<AdminResult<Json>> overview() => _run(_api.adminOverview);
  Future<AdminResult<List<Json>>> inbox() => _run(_api.adminInbox);
  Future<AdminResult<Json>> resolveInbox(String id) => _run(() => _api.adminInboxResolve(id));
  Future<AdminResult<List<Json>>> onDuty() => _run(_api.adminOnDuty);

  /// FR-MF-329: every collection of business day [date] that reached the office (`GET /mf/collections`, from = to =
  /// [date]), all pages (at most 20 × 100 rows).
  Future<AdminResult<List<Json>>> collectionsOn(String date) => _run(() async {
        final out = <Json>[];
        String? cursor;
        for (var page = 0; page < 20; page++) {
          final r = await _api.listCollections(from: date, to: date, cursor: cursor, limit: 100);
          out.addAll(((r['items'] as List?) ?? const []).cast<Json>());
          cursor = r['nextCursor'] as String?;
          if (cursor == null) break;
        }
        return out;
      });
  Future<AdminResult<List<Json>>> brokenPromises() => _run(_api.adminBrokenPromises);
  Future<AdminResult<List<Json>>> pendingPins() => _run(_api.adminPendingPins);
  /// `GET /mf/collections/conflicts` (`mf.collection.resolve`): the first page, enough for one branch's queue.
  Future<AdminResult<List<Json>>> conflicts() => _run(() async => (((await _api.listConflicts(limit: 100))['items'] as List?) ?? const []).cast<Json>());
  Future<AdminResult<Json>> decidePin(String id, {required bool approve, String? reason}) => _run(() => _api.adminPinDecision(id, approve: approve, reason: reason));
}

final adminServiceProvider = Provider<AdminService>(AdminService.new);
