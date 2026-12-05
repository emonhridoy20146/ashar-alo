import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Permission keys used by the app. Every key must exist in the master
/// catalog (field-api docs/02-requirements.md §4.17.1, `docs/mf-permission-catalog.json`) — `tool/check_permissions.dart`
/// verifies this in CI. Hidden ≠ secure: the server re-checks every call.
abstract final class Perm {
  // Transitional (removed in M3 with the ERP secondary address): the closest MF key, never a Howlader one.
  static const customerAddressRequest = 'mf.customer.view';
  static const customerAddressManage = 'mf.customer.edit';

  static const customerView = 'mf.customer.view';
  static const customerLocationPropose = 'mf.pin.propose';
  static const customerLocationApprove = 'mf.pin.approve';
  static const customerPhoneManage = 'mf.customer.phone.manage';
  // removed (Howlader only): tagView
  // removed (Howlader only): tagSet
  static const collectionRecord = 'mf.collection.record';
  static const collectionView = 'mf.collection.view';
  static const cashView = 'mf.cash.view';
  static const cashDepositRecord = 'mf.cash.deposit.record';
  static const visitRecord = 'mf.visit.record';
  static const visitView = 'mf.visit.view';
  static const noteCreate = 'mf.note.create';
  static const noteView = 'mf.note.view';
  static const promiseCreate = 'mf.promise.create';
  static const promiseView = 'mf.promise.view';
  static const attendanceRecord = 'mf.attendance.record';
  static const leaveRequest = 'mf.leave.request';
  // removed (Howlader only): handoverRequest
  // removed (Howlader only): coworkUse
  static const placeView = 'mf.place.view';
  static const placeCreate = 'mf.place.create';

  /// Office users (super admin, branch manager): move any place at once, no request (`place_edit` with location, contract 1.43.0).
  static const placeManage = 'mf.place.manage';

  /// Samity (FR-MF-230, contract 1.77.0): every role sees its samities and members' samity; only the office
  /// (super admin, area manager, branch manager) manages them, in admin-web. The app has no manage screen.
  static const samityView = 'mf.samity.view';
  static const samityManage = 'mf.samity.manage';

  /// Possible customers (contract 1.45.0, FR-M-073): field staff create and see their own.
  // removed (Howlader only): prospectCreate
  // removed (Howlader only): prospectView

  /// Staff requests (contract 1.48.0, FR-M-075): report, tell or ask the area manager or the super admin.
  // removed (Howlader only): requestCreate

  /// The customer's secondary address (contract 1.65.0, FR-CUS-025, FR-M-101): field staff add it once and ask to
  /// change or remove it; approvers decide requests; the office sets or removes it at once.
  // removed (Howlader only): customerAddressRequest
  // removed (Howlader only): customerAddressApprove
  // removed (Howlader only): customerAddressManage

  /// Admin in the app (FR-M-098, ADR-M55): office keys (super admin by default; master catalog §3.1). Any of
  /// the admin feature's `adminKeys` opens the Admin tab; each screen and action checks its own key and handles 403.
  static const reportView = 'mf.report.view';
  static const locationView = 'mf.location.view';
  static const attendanceView = 'mf.attendance.view';
  // removed (Howlader only): attendanceOverride
  static const userView = 'mf.user.view';

  /// Route history and stops of a staff member (owner request 2026-12-03, live staff sheet).
  static const locationHistoryView = 'mf.location.history.view';

  /// Admin phase 2, operations (FR-M-099).
  static const collectionVoid = 'mf.collection.void';
  static const collectionResolve = 'mf.collection.resolve';
  static const inboxView = 'mf.inbox.view';
  // removed (Howlader only): tagApprove
  static const deviceManage = 'mf.device.manage';
  // removed (Howlader only): targetView
  // removed (Howlader only): targetManage
  static const attendanceManage = 'mf.attendance.manage';

  /// Admin phase 3 (FR-M-100).
  // removed (Howlader only): payrollView
  static const settingsManage = 'mf.settings.manage';
  static const notificationBroadcast = 'mf.notice.broadcast';
  static const auditView = 'mf.audit.view';
  static const userManage = 'mf.user.manage';
  // removed (Howlader only): erpSync

  static const all = [
    customerView, samityView, customerLocationPropose, customerLocationApprove, customerPhoneManage, collectionRecord, collectionView, //
    cashView, cashDepositRecord, visitRecord, visitView, noteCreate, noteView, promiseCreate,
    promiseView, attendanceRecord, leaveRequest, reportView, locationView, attendanceView, userView, locationHistoryView,
    collectionVoid, collectionResolve, inboxView, deviceManage, attendanceManage, settingsManage, notificationBroadcast, auditView, userManage,
  ];
}

/// Effective permission keys + feature flags from the server snapshot
/// (login and every pull). Flags default OFF until the server says ON.
@immutable
class AccessSnapshot {
  const AccessSnapshot({this.permissions = const {}, this.flags = const {}});
  final Set<String> permissions;
  final Map<String, bool> flags;

  bool can(String key) => permissions.contains(key);
  bool flag(String? key) => key == null || (flags[key] ?? false);

  AccessSnapshot copyWith({Set<String>? permissions, Map<String, bool>? flags}) =>
      AccessSnapshot(permissions: permissions ?? this.permissions, flags: flags ?? this.flags);
}

class AccessController extends Notifier<AccessSnapshot> {
  @override
  AccessSnapshot build() => const AccessSnapshot();

  void set({Iterable<String>? permissions, Map<String, bool>? flags}) {
    state = state.copyWith(permissions: permissions?.toSet(), flags: flags);
  }

  void clear() => state = const AccessSnapshot();
}

final accessProvider = NotifierProvider<AccessController, AccessSnapshot>(AccessController.new);

/// Shows [child] only when the user holds [permission] (and [flag] is on).
class Can extends ConsumerWidget {
  const Can({super.key, required this.permission, this.flag, required this.child, this.otherwise});
  final String permission;
  final String? flag;
  final Widget child;
  final Widget? otherwise;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(accessProvider);
    return a.can(permission) && a.flag(flag) ? child : (otherwise ?? const SizedBox.shrink());
  }
}
