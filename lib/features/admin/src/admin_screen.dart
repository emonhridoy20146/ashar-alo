import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/permissions/permission_service.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../l10n/app_localizations.dart';
import 'admin_data.dart';
import 'admin_widgets.dart';

/// Any of these opens the Admin tab (FR-MF-307); each screen and action then checks its own key.
const _officeKeys = [Perm.reportView, Perm.locationView, Perm.attendanceView, Perm.inboxView, Perm.customerLocationApprove];

bool hasOfficeKey(AccessSnapshot a) => _officeKeys.any(a.can);

/// The Admin tab: today's numbers on top, then the lists a manager works through. Online only; "ইন্টারনেট প্রয়োজন"
/// with a retry when there is no network.
class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});
  @override
  ConsumerState<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends ConsumerState<AdminScreen> {
  AdminResult<Map<String, dynamic>>? _overview;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final access = ref.read(accessProvider);
    final r = access.can(Perm.reportView) ? await ref.read(adminServiceProvider).overview() : const AdminResult<Map<String, dynamic>>.ok(null);
    if (!mounted) return;
    setState(() {
      _overview = r;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final access = ref.watch(accessProvider);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final o = _overview?.data;
    final err = _overview?.error;
    Widget tile(String label, Widget value, {String? route}) => Expanded(
          child: AppCard(
            onTap: route == null ? null : () => context.push(route),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: Space.s4),
              DefaultTextStyle(style: t.titleLarge!.copyWith(fontWeight: FontWeight.w700), child: value),
            ]),
          ),
        );
    int n(Object? v) => ((v as num?) ?? 0).toInt();
    return Scaffold(
      appBar: AppBar(title: Text(l.officeTitle)),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s32),
          children: [
            if (_loading && o == null)
              const Padding(padding: EdgeInsets.all(Space.s32), child: Center(child: CircularProgressIndicator()))
            else if (err != null)
              AdminErrorView(error: err, onRetry: _load)
            else if (o != null) ...[
              Row(children: [
                tile(l.officeCollectedToday, MoneyText(n((o['collections'] as Map?)?['todayPoisha']))),
                const SizedBox(width: Space.cardGap),
                tile(l.officeOutstanding, MoneyText(n((o['portfolio'] as Map?)?['outstandingPoisha']))),
              ]),
              const SizedBox(height: Space.cardGap),
              Row(children: [
                tile(l.officeBrokenPromises, Text(f.num(n((o['promises'] as Map?)?['brokenCount']))), route: '/admin/broken-promises'),
                const SizedBox(width: Space.cardGap),
                tile(l.officePinsWaiting, Text(f.num(n(o['pinsWaiting']))), route: '/admin/pins'),
              ]),
              const SizedBox(height: Space.cardGap),
              Row(children: [
                tile(l.officeConflicts, Text(f.num(n(o['conflicts'])))),
                const SizedBox(width: Space.cardGap),
                tile(l.officeActiveLoans, Text(f.num(n((o['portfolio'] as Map?)?['loans'])))),
              ]),
              const SizedBox(height: Space.s8),
              Text(l.officeAsOf(f.date('${o['date']}')), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
            ],
            const SizedBox(height: Space.s16),
            if (access.can(Perm.inboxView)) AdminLinkTile(icon: AloIcons.inbox_rounded, label: l.officeInbox, route: '/admin/inbox'),
            if (access.can(Perm.locationView)) AdminLinkTile(icon: AloIcons.my_location_rounded, label: l.officeOnDuty, route: '/admin/on-duty'),
            if (access.can(Perm.promiseView)) AdminLinkTile(icon: AloIcons.handshake_rounded, label: l.officeBrokenPromises, route: '/admin/broken-promises'),
            if (access.can(Perm.customerLocationApprove)) AdminLinkTile(icon: AloIcons.pin_drop_rounded, label: l.officePins, route: '/admin/pins'),
          ],
        ),
      ),
    );
  }
}
