import 'package:ashar_alo/core/api/api_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MF bootstrap page: done=false pages on, the last page gives feedSeq as the first pull cursor', () {
    final mid = SyncPullResponse.fromBootstrapJson({'stage': 'customers', 'items': [], 'done': false, 'nextCursor': 'c2', 'serverTime': '2026-12-04T00:00:00Z'});
    expect(mid.hasMore, isTrue);
    expect(mid.bootstrapCursor, 'c2');
    final last = SyncPullResponse.fromBootstrapJson({'stage': 'x', 'items': [], 'done': true, 'feedSeq': 42, 'nextCursor': null, 'serverTime': '2026-12-04T00:00:00Z'});
    expect(last.hasMore, isFalse);
    expect(last.nextCursor, '42');
  });

  test('MF pull reads permissions and flags from `me`; push result status maps to result', () {
    final p = SyncPullResponse.fromJson({
      'changes': [],
      'nextCursor': '7',
      'hasMore': false,
      'me': {'permissions': ['mf.customer.view'], 'flags': {'mf.module.customers': true}, 'attendanceRequired': false},
    });
    expect(p.permissions, ['mf.customer.view']);
    // the server's `mf.module.customers` is read as the app's `module.customers` (see flag_keys_test)
    expect(p.flags, {'module.customers': true});
    final r = SyncPushResult.fromJson({'mutationId': 'm1', 'status': 'conflict', 'code': 'LOAN_CLOSED', 'message': 'x'});
    expect(r.result, 'conflict');
    expect(r.conflictCode, 'LOAN_CLOSED');
  });

  test('MF app config: enabled=false is the kill switch; minVersion gates', () {
    final c = AppConfig.fromJson({'enabled': false, 'minVersion': '1.2.0'});
    expect(c.killSwitch, isTrue);
    expect(c.minAppVersion, '1.2.0');
  });
}
