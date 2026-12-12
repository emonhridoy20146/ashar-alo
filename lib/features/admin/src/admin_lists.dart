import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_models.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../l10n/app_localizations.dart';
import 'admin_data.dart';
import 'admin_widgets.dart';

typedef _Loader = Future<AdminResult<List<Json>>> Function(AdminService s);
typedef _RowBuilder = Widget Function(BuildContext context, WidgetRef ref, Json row, Future<void> Function() reload);

/// An online list: loads on open and on pull, tells offline / not allowed / failed, and never stores the rows.
class _AdminListScreen extends ConsumerStatefulWidget {
  const _AdminListScreen({required this.title, required this.key_, required this.load, required this.row, required this.emptyIcon, required this.emptyText});
  final String title;
  final String key_;
  final _Loader load;
  final _RowBuilder row;
  final IconData emptyIcon;
  final String emptyText;
  @override
  ConsumerState<_AdminListScreen> createState() => _AdminListScreenState();
}

class _AdminListScreenState extends ConsumerState<_AdminListScreen> {
  AdminResult<List<Json>>? _r;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    if (!mounted) return;
    setState(() => _loading = true);
    final r = ref.read(accessProvider).can(widget.key_) ? await widget.load(ref.read(adminServiceProvider)) : const AdminResult<List<Json>>.err(AdminError.forbidden);
    if (!mounted) return;
    setState(() {
      _r = r;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rows = _r?.data;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: _loading && rows == null
            ? const Center(child: CircularProgressIndicator())
            : _r?.error != null
                ? ListView(children: [AdminErrorView(error: _r!.error!, onRetry: _reload)])
                : rows!.isEmpty
                    ? ListView(children: [EmptyState(icon: widget.emptyIcon, title: widget.emptyText, body: '')])
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s16, Space.screen, Space.s32),
                        itemCount: rows.length,
                        separatorBuilder: (_, _) => const SizedBox(height: Space.cardGap),
                        itemBuilder: (c, i) => widget.row(c, ref, rows[i], _reload),
                      ),
      ),
    );
  }
}

String _name(Object? ref) => (((ref as Map?)?['name'] as Map?)?['bn'] as String?) ?? '';

/// `/admin/inbox`: open items; "নিষ্পত্তি" resolves one.
class AdminInboxScreen extends StatelessWidget {
  const AdminInboxScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _AdminListScreen(
      title: l.officeInbox,
      key_: Perm.inboxView,
      load: (s) => s.inbox(),
      emptyIcon: AloIcons.inbox_rounded,
      emptyText: l.officeInboxEmpty,
      row: (context, ref, r, reload) {
        final link = r['link'] as String?;
        return AppCard(
          padding: EdgeInsets.zero,
          onTap: link != null && link.startsWith('/') && !link.startsWith('/mf') ? () => context.push(link) : null,
          child: ListTile(
            minTileHeight: 64,
            leading: Icon(r['severity'] == 'critical' ? AloIcons.error_rounded : AloIcons.warning_amber_rounded),
            title: Text((r['title'] as String?) ?? (r['type'] as String? ?? '')),
            trailing: TextButton(
              onPressed: () async {
                final res = await ref.read(adminServiceProvider).resolveInbox(r['id'] as String);
                if (res.error == null) {
                  await reload();
                } else if (context.mounted) {
                  showAppSnack(context, res.error == AdminError.offline ? l.reportOffline : l.errorGeneric);
                }
              },
              child: Text(l.officeResolve),
            ),
          ),
        );
      },
    );
  }
}

/// `/admin/on-duty`: who is on duty now and how long ago their last place was.
class AdminOnDutyScreen extends StatelessWidget {
  const AdminOnDutyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _AdminListScreen(
      title: l.officeOnDuty,
      key_: Perm.locationView,
      load: (s) => s.onDuty(),
      emptyIcon: AloIcons.my_location_rounded,
      emptyText: l.officeOnDutyEmpty,
      row: (context, ref, r, _) {
        final f = ref.watch(fmtProvider);
        final age = (r['ageSec'] as num?)?.toInt();
        final bat = r['battery'] as num?;
        return AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            minTileHeight: 64,
            leading: const Icon(AloIcons.person_pin_circle_rounded),
            title: Text('${_name(r)} ${r['employeeCode'] ?? ''}'.trim()),
            subtitle: Text(age == null ? l.officeNoFix : l.officeSeenAgo(f.num((age / 60).round()))),
            trailing: bat == null ? null : Text('${f.num(bat.toInt())}%'),
          ),
        );
      },
    );
  }
}

/// `/admin/broken-promises`: broken, nobody followed up; a tap opens the customer.
class AdminBrokenPromisesScreen extends StatelessWidget {
  const AdminBrokenPromisesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _AdminListScreen(
      title: l.officeBrokenPromises,
      key_: Perm.promiseView,
      load: (s) => s.brokenPromises(),
      emptyIcon: AloIcons.handshake_rounded,
      emptyText: l.officeBrokenEmpty,
      row: (context, ref, r, _) {
        final f = ref.watch(fmtProvider);
        final cid = r['customerId'] as String?;
        return AppCard(
          padding: EdgeInsets.zero,
          onTap: cid == null ? null : () => context.push('/customers/$cid'),
          child: ListTile(
            minTileHeight: 64,
            leading: const Icon(AloIcons.heart_broken_rounded),
            title: Text(f.money(((r['promisedAmountPoisha'] as num?) ?? 0).toInt())),
            subtitle: Text('${_name(r['createdBy'])} · ${r['promisedDate'] ?? ''}'),
            trailing: const Icon(AloIcons.chevron_right_rounded),
          ),
        );
      },
    );
  }
}

/// `/admin/pins`: pending pin moves; approve or reject one by one.
class AdminPinsScreen extends StatelessWidget {
  const AdminPinsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _AdminListScreen(
      title: l.officePins,
      key_: Perm.customerLocationApprove,
      load: (s) => s.pendingPins(),
      emptyIcon: AloIcons.pin_drop_rounded,
      emptyText: l.officePinsEmpty,
      row: (context, ref, r, reload) {
        final f = ref.watch(fmtProvider);
        final d = (r['distanceM'] as num?)?.round();
        Future<void> decide(bool approve) async {
          final res = await ref.read(adminServiceProvider).decidePin(r['id'] as String, approve: approve, reason: approve ? null : l.officePinRejectReason);
          if (res.error == null) {
            await reload();
          } else if (context.mounted) {
            showAppSnack(context, res.error == AdminError.offline ? l.reportOffline : l.errorGeneric);
          }
        }

        return AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_name(r['proposedBy']), style: Theme.of(context).textTheme.titleSmall),
            if (d != null) Text(l.officePinDistance(f.num(d))),
            const SizedBox(height: Space.s8),
            Wrap(spacing: Space.s8, runSpacing: Space.s8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              OutlinedButton(onPressed: () => decide(false), child: Text(l.officeReject)),
              FilledButton(onPressed: () => decide(true), child: Text(l.officeApprove)),
              TextButton(onPressed: () => context.push('/customers/${r['customerId']}'), child: Text(l.officeOpenCustomer)),
            ]),
          ]),
        );
      },
    );
  }
}
