import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_models.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper_kit.dart';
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
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final rows = _r?.data;
    // The page head: the office as the kicker (with how many rows once they are read), the list's name as the title.
    final head = PageHead(kicker: rows == null || rows.isEmpty ? l.officeTitle : '${l.officeTitle} · ${f.num(rows.length)}', title: widget.title);
    return Scaffold(
      appBar: paperAppBar(context),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: _loading && rows == null
            ? ListView(physics: const AlwaysScrollableScrollPhysics(), children: [head, const LedgerSkeleton()])
            : _r?.error != null
                ? ListView(physics: const AlwaysScrollableScrollPhysics(), children: [head, AdminErrorView(error: _r!.error!, onRetry: _reload)])
                : rows!.isEmpty
                    ? ListView(physics: const AlwaysScrollableScrollPhysics(), children: [head, EmptyState(icon: widget.emptyIcon, title: widget.emptyText, body: '')])
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: Space.s48),
                        itemCount: rows.length + 1,
                        // Ledger rows on the paper, ruled off; the first "row" is the page head.
                        separatorBuilder: (_, i) => i == 0 ? Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: Theme.of(context).colorScheme.onSurface)) : const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                        itemBuilder: (c, i) => i == 0 ? head : widget.row(c, ref, rows[i - 1], _reload),
                      ),
      ),
    );
  }
}

/// The leading mark of an office row: an icon in the tone of what the row says.
class _Mark extends StatelessWidget {
  const _Mark(this.icon, this.style);
  final IconData icon;
  final StatusStyle style;
  @override
  Widget build(BuildContext context) => Container(
        width: Space.s40,
        height: Space.s40,
        decoration: BoxDecoration(color: style.bg, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: style.fg),
      );
}

/// An ISO date of the office answer in the user's format; anything else as it came.
String _date(Fmt f, Object? d) => d is String && RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(d) ? f.date(d) : '${d ?? ''}';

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
        final critical = r['severity'] == 'critical';
        final sem = context.semanticColors;
        return ListTile(
          minTileHeight: Sizes.row2,
          contentPadding: const EdgeInsetsDirectional.only(start: Space.screen, end: Space.s8),
          onTap: link != null && link.startsWith('/') && !link.startsWith('/mf') ? () => context.push(link) : null,
          leading: _Mark(critical ? AloIcons.error_rounded : AloIcons.warning_amber_rounded, critical ? sem.danger : sem.warning),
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
        final t = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final sem = context.semanticColors;
        return ListTile(
          minTileHeight: Sizes.row2,
          leading: _Mark(AloIcons.person_pin_circle_rounded, age == null ? StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh) : sem.success),
          title: Text('${_name(r)} ${r['employeeCode'] ?? ''}'.trim()),
          subtitle: Text(age == null ? l.officeNoFix : l.officeSeenAgo(f.num((age / 60).round()))),
          trailing: bat == null
              ? null
              : Text('${f.num(bat.toInt())}%', style: AppTheme.tabular(t.titleSmall!).copyWith(color: cs.onSurface)),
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
        final t = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final who = _name(r['createdBy']);
        final date = _date(f, r['promisedDate']);
        // Who took the promise and for which day on the left, the amount in its column on the right.
        return ListTile(
          minTileHeight: Sizes.row2,
          contentPadding: const EdgeInsetsDirectional.only(start: Space.screen, end: Space.s12),
          onTap: cid == null ? null : () => context.push('/customers/$cid'),
          leading: _Mark(AloIcons.heart_broken_rounded, context.semanticColors.danger),
          title: Text(who.isEmpty ? date : who, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: who.isEmpty || date.isEmpty ? null : Text(date),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            MoneyText(((r['promisedAmountPoisha'] as num?) ?? 0).toInt(), style: t.titleMedium),
            Icon(AloIcons.chevron_right_rounded, size: 20, color: cid == null ? Colors.transparent : cs.onSurfaceVariant),
          ]),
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

        final t = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        // One ledger row: who asked and how far the pin moves, the member as a row link, then the two decisions as
        // pills side by side (reject on the left, approve as the filled one).
        return Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _Mark(AloIcons.pin_drop_rounded, context.semanticColors.info),
              const SizedBox(width: Space.s12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_name(r['proposedBy']), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                  if (d != null) Text(l.officePinDistance(f.num(d)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                ]),
              ),
            ]),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                style: TextButton.styleFrom(padding: const EdgeInsetsDirectional.only(start: Space.s40 + Space.s12, end: Space.s12)),
                onPressed: () => context.push('/customers/${r['customerId']}'),
                icon: const Icon(AloIcons.arrow_forward_rounded, size: 18),
                iconAlignment: IconAlignment.end,
                label: Text(l.officeOpenCustomer),
              ),
            ),
            const SizedBox(height: Space.s4),
            Row(children: [
              Expanded(child: OutlinedButton(style: OutlinedButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget)), onPressed: () => decide(false), child: Text(l.officeReject))),
              const SizedBox(width: Space.s12),
              Expanded(child: FilledButton(style: FilledButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget)), onPressed: () => decide(true), child: Text(l.officeApprove))),
            ]),
          ]),
        );
      },
    );
  }
}
