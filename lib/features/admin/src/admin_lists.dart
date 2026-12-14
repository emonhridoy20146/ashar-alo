import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_models.dart';
import '../../../core/providers.dart' show mapProviderConfigProvider, mapTilesEnabledProvider;
import '../../../core/map/map_tiles.dart';
import '../../../core/location/fix_grade.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart' show customerProvider, todayProvider;
import 'admin_data.dart';
import 'admin_screen.dart' show OfficeList;
import 'admin_widgets.dart';

typedef _Loader = Future<AdminResult<List<Json>>> Function(AdminService s);
typedef _RowBuilder = Widget Function(BuildContext context, WidgetRef ref, Json row, Future<void> Function() reload);

/// An online list: loads on open and on pull, tells offline / not allowed / failed, and never stores the rows.
class _AdminListScreen extends ConsumerStatefulWidget {
  const _AdminListScreen({required this.title, required this.list, required this.load, required this.row, required this.emptyIcon, required this.emptyText, this.note, this.headTrailing});
  final String title;

  /// Which office list this is: its key and module flag are checked before anything is asked of the server.
  final OfficeList list;
  final _Loader load;
  final _RowBuilder row;
  final IconData emptyIcon;
  final String emptyText;

  /// A margin note under the page head while there are rows (e.g. where the rows are decided).
  final String? note;

  /// An action at the right of the page head (e.g. "ম্যাপে দেখুন").
  final Widget? headTrailing;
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
    final r = widget.list.allows(ref.read(accessProvider)) ? await widget.load(ref.read(adminServiceProvider)) : const AdminResult<List<Json>>.err(AdminError.forbidden);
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
    final head = PageHead(kicker: rows == null || rows.isEmpty ? l.officeTitle : '${l.officeTitle} · ${f.num(rows.length)}', title: widget.title, trailing: widget.headTrailing);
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
                        // Ledger rows on the paper, ruled off; the first "row" is the page head (with its note).
                        separatorBuilder: (_, i) => i == 0 ? Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: Theme.of(context).colorScheme.onSurface)) : const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                        itemBuilder: (c, i) => i == 0 ? (widget.note == null ? head : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [head, _HeadNote(widget.note!)])) : widget.row(c, ref, rows[i - 1], _reload),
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

/// A person's name from an office answer (`{name: {bn, en}}`) in the app's language, Bangla when there is no other.
String _name(BuildContext context, Object? ref) {
  final n = (ref as Map?)?['name'] as Map?;
  final en = Localizations.localeOf(context).languageCode == 'en' ? (n?['en'] as String?) : null;
  return en ?? (n?['bn'] as String?) ?? '';
}

/// The member's name from the phone's own list (the office answers carry only the id); empty while it is not there.
String _customerName(BuildContext context, WidgetRef ref, String? id) {
  if (id == null) return '';
  return ref.watch(customerProvider(id)).value?.nameOf(Localizations.localeOf(context).languageCode) ?? '';
}

/// Whether [link] opens a page of this app; an inbox link the app has no page for is not offered as a tap.
bool _opensInApp(BuildContext context, String? link) {
  if (link == null || !link.startsWith('/') || link.startsWith('/mf')) return false;
  final m = GoRouter.of(context).configuration.findMatch(Uri.parse(link));
  return !m.isError && m.isNotEmpty;
}

/// Sends one office decision: a busy row cannot send it twice; the answer is told in a snack bar, and the list is read
/// again when it went through or when the item is gone (decided by someone else).
Future<void> _decide(BuildContext context, Future<AdminResult<Object?>> Function() send, {required String done, required Future<void> Function() reload}) async {
  final l = AppLocalizations.of(context);
  final res = await send();
  if (!context.mounted) return;
  showAppSnack(context, res.error == null ? done : adminErrorText(l, res.error!));
  if (res.error == null || res.error == AdminError.notFound) await reload();
}

/// `/admin/inbox`: open items; "নিষ্পত্তি" resolves one.
class AdminInboxScreen extends StatelessWidget {
  const AdminInboxScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _AdminListScreen(
      title: l.officeInbox,
      list: OfficeList.inbox,
      load: (s) => s.inbox(),
      emptyIcon: AloIcons.inbox_rounded,
      emptyText: l.officeInboxEmpty,
      row: (context, ref, r, reload) => _InboxRow(r: r, reload: reload),
    );
  }
}

/// One open inbox item: its mark and title (a tap opens the page it points to, when the app has one), and
/// "নিষ্পত্তি", which turns into a small wait mark while it is sent.
class _InboxRow extends ConsumerStatefulWidget {
  const _InboxRow({required this.r, required this.reload});
  final Json r;
  final Future<void> Function() reload;
  @override
  ConsumerState<_InboxRow> createState() => _InboxRowState();
}

class _InboxRowState extends ConsumerState<_InboxRow> {
  bool _busy = false;

  Future<void> _resolve() async {
    setState(() => _busy = true);
    final l = AppLocalizations.of(context);
    await _decide(context, () => ref.read(adminServiceProvider).resolveInbox(widget.r['id'] as String), done: l.officeResolved, reload: widget.reload);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final r = widget.r;
    final link = r['link'] as String?;
    final critical = r['severity'] == 'critical';
    final sem = context.semanticColors;
    return ListTile(
      minTileHeight: Sizes.row2,
      contentPadding: const EdgeInsetsDirectional.only(start: Space.screen, end: Space.s8),
      onTap: _opensInApp(context, link) ? () => context.push(link!) : null,
      leading: _Mark(critical ? AloIcons.error_rounded : AloIcons.warning_amber_rounded, critical ? sem.danger : sem.warning),
      title: Text((r['title'] as String?) ?? (r['type'] as String? ?? '')),
      trailing: TextButton(
        style: TextButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
        onPressed: _busy ? null : _resolve,
        child: _busy ? const SizedBox.square(dimension: Space.s20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l.officeResolve),
      ),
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
      list: OfficeList.onDuty,
      load: (s) => s.onDuty(),
      emptyIcon: AloIcons.my_location_rounded,
      emptyText: l.officeOnDutyEmpty,
      // FR-MF-330: the same staff on a map.
      headTrailing: TextButton.icon(
        key: const Key('office-on-duty-map'),
        style: TextButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget)),
        onPressed: () => context.push('/admin/on-duty/map'),
        icon: const Icon(AloIcons.map_outlined, size: 20),
        label: Text(l.officeOnDutyMap),
      ),
      row: (context, ref, r, _) {
        final f = ref.watch(fmtProvider);
        final age = (r['ageSec'] as num?)?.toInt();
        final bat = r['battery'] as num?;
        final acc = (r['accuracyM'] as num?)?.toDouble();
        final t = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final sem = context.semanticColors;
        final state = _staffState(l, r);
        return ListTile(
          minTileHeight: Sizes.row2,
          leading: _Mark(AloIcons.person_pin_circle_rounded, _staffStyle(context, r)),
          title: Text('${_name(context, r)} ${r['employeeCode'] ?? ''}'.trim()),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text([age == null ? l.officeNoFix : l.officeSeenAgo(f.num((age / 60).round())), ?state].join(' · ')),
              // FR-MF-330: how good that last fix was (FR-MF-176 grades), never a block.
              if (age != null && acc != null) ...[
                const SizedBox(height: Space.s4),
                FixGradeBadge(accuracyM: acc),
              ],
              if (r['mock'] == true) Text(l.officeMock, style: t.bodySmall!.copyWith(color: sem.danger.fg)),
            ],
          ),
          // The battery as a bare figure on the screen; TalkBack says what it is.
          trailing: bat == null
              ? null
              : Semantics(
                  label: l.officeBattery('${f.num(bat.toInt())}%'),
                  child: ExcludeSemantics(child: Text('${f.num(bat.toInt())}%', style: AppTheme.tabular(t.titleSmall!).copyWith(color: cs.onSurface))),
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
      list: OfficeList.brokenPromises,
      load: (s) => s.brokenPromises(),
      emptyIcon: AloIcons.handshake_rounded,
      emptyText: l.officeBrokenEmpty,
      row: (context, ref, r, _) {
        final f = ref.watch(fmtProvider);
        final cid = r['customerId'] as String?;
        final t = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final member = _customerName(context, ref, cid);
        final who = _name(context, r['createdBy']);
        final date = _date(f, r['promisedDate']);
        // The member on the left (from the phone's list; the answer has only the id), with the day and who took the
        // promise under it; the amount in its column on the right.
        final meta = [date, who].where((x) => x.isNotEmpty).join(' · ');
        final title = member.isNotEmpty ? member : (who.isNotEmpty ? who : date);
        return ListTile(
          minTileHeight: Sizes.row2,
          contentPadding: const EdgeInsetsDirectional.only(start: Space.screen, end: Space.s12),
          onTap: cid == null ? null : () => context.push('/customers/$cid'),
          leading: _Mark(AloIcons.heart_broken_rounded, context.semanticColors.danger),
          title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: member.isEmpty ? (who.isEmpty || date.isEmpty ? null : Text(date)) : (meta.isEmpty ? null : Text(meta, maxLines: 2, overflow: TextOverflow.ellipsis)),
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
      list: OfficeList.pins,
      load: (s) => s.pendingPins(),
      emptyIcon: AloIcons.pin_drop_rounded,
      emptyText: l.officePinsEmpty,
      row: (context, ref, r, reload) => _PinRow(r: r, reload: reload),
    );
  }
}

/// One pending pin move as a ledger row: the member and who asked, how far the pin moves, the member page as a row
/// link, then the two decisions as pills side by side (reject on the left, approve as the filled one). While one is
/// sent both wait, so a second tap cannot decide twice.
class _PinRow extends ConsumerStatefulWidget {
  const _PinRow({required this.r, required this.reload});
  final Json r;
  final Future<void> Function() reload;
  @override
  ConsumerState<_PinRow> createState() => _PinRowState();
}

class _PinRowState extends ConsumerState<_PinRow> {
  bool _busy = false;

  Future<void> _decidePin(bool approve) async {
    setState(() => _busy = true);
    final l = AppLocalizations.of(context);
    await _decide(
      context,
      () => ref.read(adminServiceProvider).decidePin(widget.r['id'] as String, approve: approve, reason: approve ? null : l.officePinRejectReason),
      done: approve ? l.officePinApproved : l.officePinRejected,
      reload: widget.reload,
    );
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final r = widget.r;
    final cid = r['customerId'] as String?;
    final d = (r['distanceM'] as num?)?.round();
    final member = _customerName(context, ref, cid);
    final who = _name(context, r['proposedBy']);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _Mark(AloIcons.pin_drop_rounded, context.semanticColors.info),
          const SizedBox(width: Space.s12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(member.isNotEmpty ? member : who, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
              if (member.isNotEmpty && who.isNotEmpty) Text(who, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
              if (d != null) Text(l.officePinDistance(f.num(d)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
        ]),
        if (cid != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              style: TextButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget), padding: const EdgeInsetsDirectional.only(start: Space.s40 + Space.s12, end: Space.s12)),
              onPressed: () => context.push('/customers/$cid'),
              icon: const Icon(AloIcons.arrow_forward_rounded, size: 18),
              iconAlignment: IconAlignment.end,
              label: Text(l.officeOpenCustomer),
            ),
          ),
        const SizedBox(height: Space.s4),
        Row(children: [
          Expanded(child: OutlinedButton(key: const Key('pin-reject'), style: OutlinedButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget)), onPressed: _busy ? null : () => _decidePin(false), child: Text(l.officeReject))),
          const SizedBox(width: Space.s12),
          Expanded(child: FilledButton(key: const Key('pin-approve'), style: FilledButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget)), onPressed: _busy ? null : () => _decidePin(true), child: Text(l.officeApprove))),
        ]),
      ]),
    );
  }
}

/// A margin note under a list's page head (info tone): one or two lines on what the list is for.
class _HeadNote extends StatelessWidget {
  const _HeadNote(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
        child: MarginNote(tone: context.semanticColors.info, child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
      );
}

/// Why the server holds a collection in conflict (`MfCollection.conflictCode`), in the user's language.
String _conflictReason(AppLocalizations l, Object? code) => switch (code) {
      'LOAN_CLOSED' => l.officeConflictLoanClosed,
      'LOAN_NOT_FOUND' => l.officeConflictLoanNotFound,
      'CUSTOMER_CLOSED' => l.officeConflictCustomerClosed,
      'NOT_IN_SCOPE_AT_RECORD_TIME' => l.officeConflictOutOfScope,
      _ => l.officeConflictOther,
    };

/// `/admin/conflicts` (FR-MF-307): collections field-api holds in conflict (`GET /mf/collections/conflicts`,
/// `mf.collection.resolve`). Read only: the decision (apply, refund, void, with a note and proof) is made in
/// admin-web; a tap opens the member. The amount is the server's, never an official balance change.
class AdminConflictsScreen extends StatelessWidget {
  const AdminConflictsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _AdminListScreen(
      title: l.officeConflicts,
      list: OfficeList.conflicts,
      load: (s) => s.conflicts(),
      emptyIcon: AloIcons.sync_problem_rounded,
      emptyText: l.officeConflictsEmpty,
      note: l.officeConflictsNote,
      row: (context, ref, r, _) {
        final f = ref.watch(fmtProvider);
        final cid = r['customerId'] as String?;
        final t = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final member = _customerName(context, ref, cid);
        final who = _name(context, r['collector']);
        final at = DateTime.tryParse((r['recordedAt'] as String?) ?? '');
        final date = r['businessDate'] != null ? _date(f, r['businessDate']) : (at == null ? '' : f.dateTime(at.toUtc()));
        final receipt = (r['receiptNo'] as String?) ?? '';
        // The member on the left (from the phone's list; the answer has only the id), why it is held and who took it
        // on which day under it; the amount in its column on the right.
        final meta = [_conflictReason(l, r['conflictCode']), [date, who].where((x) => x.isNotEmpty).join(' · ')].where((x) => x.isNotEmpty).join('\n');
        return ListTile(
          minTileHeight: Sizes.row2,
          contentPadding: const EdgeInsetsDirectional.only(start: Space.screen, end: Space.s12),
          onTap: cid == null ? null : () => context.push('/customers/$cid'),
          leading: _Mark(AloIcons.sync_problem_rounded, context.semanticColors.warning),
          title: Text(member.isNotEmpty ? member : receipt, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text(meta, maxLines: 3, overflow: TextOverflow.ellipsis),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            MoneyText(((r['amountPoisha'] as num?) ?? 0).toInt(), style: t.titleMedium),
            Icon(AloIcons.chevron_right_rounded, size: 20, color: cid == null ? Colors.transparent : cs.onSurfaceVariant),
          ]),
        );
      },
    );
  }
}


/// FR-MF-330: what the office answer says about a staff member's last place, in words (break, old, lost); null when
/// it is up to date. `freshness` (fresh / stale / lost) and `onBreak` come from `GET /mf/location/latest`.
String? _staffState(AppLocalizations l, Json r) {
  if (r['onBreak'] == true) return l.officeOnBreak;
  return switch (r['freshness']) {
    'stale' => l.officeStale,
    'lost' => r['at'] == null ? null : l.officeLost,
    _ => null,
  };
}

/// The tone of a staff member's mark: up to date = success, break / old = warning, lost or none = muted.
StatusStyle _staffStyle(BuildContext context, Json r) {
  final cs = Theme.of(context).colorScheme;
  final sem = context.semanticColors;
  if (r['at'] == null || r['ageSec'] == null && r['lat'] == null) return StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh);
  if (r['mock'] == true) return sem.danger;
  if (r['onBreak'] == true || r['freshness'] == 'stale') return sem.warning;
  if (r['freshness'] == 'lost') return StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh);
  return sem.success;
}

/// `/admin/on-duty/map` (FR-MF-330): the staff on duty now (`GET /mf/location/latest` answers only those) as marks on
/// the map, each with its last fix time and how good it was. Online only, read once on open and on refresh; nothing
/// is stored. Gated like the list: `mf.location.view` and `module.location`.
class AdminOnDutyMapScreen extends ConsumerStatefulWidget {
  const AdminOnDutyMapScreen({super.key});
  @override
  ConsumerState<AdminOnDutyMapScreen> createState() => _AdminOnDutyMapScreenState();
}

class _AdminOnDutyMapScreenState extends ConsumerState<AdminOnDutyMapScreen> {
  AdminResult<List<Json>>? _r;
  bool _loading = true;
  String? _selected;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    setState(() => _loading = true);
    final r = OfficeList.onDuty.allows(ref.read(accessProvider)) ? await ref.read(adminServiceProvider).onDuty() : const AdminResult<List<Json>>.err(AdminError.forbidden);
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
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final rows = _r?.data ?? const <Json>[];
    final placed = [for (final r in rows) if (r['lat'] is num && r['lng'] is num && r['at'] != null) r];
    final unplaced = rows.length - placed.length;
    final head = PageHead(
      kicker: rows.isEmpty ? l.officeTitle : '${l.officeTitle} · ${f.num(rows.length)}',
      title: l.officeOnDutyMapTitle,
      body: unplaced > 0 ? l.officeMapNoFix(f.num(unplaced)) : null,
    );
    if (_loading && _r == null) return Scaffold(appBar: paperAppBar(context), body: ListView(children: [head, const LedgerSkeleton()]));
    if (_r?.error != null) {
      return Scaffold(appBar: paperAppBar(context), body: ListView(children: [head, AdminErrorView(error: _r!.error!, onRetry: _reload)]));
    }
    if (placed.isEmpty) {
      return Scaffold(
        appBar: paperAppBar(context),
        body: RefreshIndicator(
          onRefresh: _reload,
          child: ListView(physics: const AlwaysScrollableScrollPhysics(), children: [head, EmptyState(icon: AloIcons.my_location_rounded, title: rows.isEmpty ? l.officeOnDutyEmpty : l.officeNoFix, body: '')]),
        ),
      );
    }
    final points = [for (final r in placed) LatLng((r['lat'] as num).toDouble(), (r['lng'] as num).toDouble())];
    final config = ref.watch(mapProviderConfigProvider);
    final tilesOn = ref.watch(mapTilesEnabledProvider);
    final sel = placed.where((r) => r['userId'] == _selected).firstOrNull;
    return Scaffold(
      appBar: paperAppBar(context, actions: [
        IconButton(key: const Key('office-map-refresh'), tooltip: l.actionRetry, onPressed: _reload, icon: const Icon(AloIcons.refresh_rounded)),
      ]),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          head,
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  options: MapOptions(
                    initialCameraFit: points.length == 1
                        ? null
                        : CameraFit.coordinates(coordinates: points, padding: const EdgeInsets.fromLTRB(Space.s64, Space.s64, Space.s64, Space.s64 + Space.s32), maxZoom: 16),
                    initialCenter: points.first,
                    initialZoom: 15,
                    maxZoom: config.maxZoom.toDouble(),
                    backgroundColor: cs.surfaceContainer,
                    onTap: (_, _) => setState(() => _selected = null),
                  ),
                  children: [
                    if (tilesOn) AloTileLayer(config: config),
                    MarkerLayer(markers: [
                      for (final r in placed)
                        Marker(
                          point: LatLng((r['lat'] as num).toDouble(), (r['lng'] as num).toDouble()),
                          width: 48,
                          height: 48,
                          child: Semantics(
                            button: true,
                            label: l.officeMapStaffA11y(_name(context, r), _staffState(l, r) ?? l.officeFresh),
                            child: GestureDetector(
                              key: ValueKey('office-map-staff-${r['userId']}'),
                              onTap: () => setState(() => _selected = r['userId'] as String?),
                              child: _Mark(AloIcons.person_pin_circle_rounded, _staffStyle(context, r)),
                            ),
                          ),
                        ),
                    ]),
                    if (tilesOn)
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(padding: const EdgeInsets.all(Space.s4), child: Text(config.attributionLine, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant))),
                      ),
                  ],
                ),
                if (sel != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: MapFootSheet(child: _StaffSheet(r: sel)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The picked staff member on the map: name, the last fix's clock time and age, its grade, break / old / fake.
class _StaffSheet extends ConsumerWidget {
  const _StaffSheet({required this.r});
  final Json r;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final at = DateTime.tryParse('${r['at']}');
    final age = (r['ageSec'] as num?)?.toInt() ?? 0;
    final acc = (r['accuracyM'] as num?)?.toDouble();
    final state = _staffState(l, r);
    return Padding(
      key: const Key('office-map-sheet'),
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s16, Space.screen, Space.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${_name(context, r)} ${r['employeeCode'] ?? ''}'.trim(), style: t.titleMedium),
          const SizedBox(height: Space.s4),
          if (at != null) Text(l.officeFixAt(f.time(at), f.num((age / 60).round())), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
          if (state != null) Text(state, style: t.bodyMedium!.copyWith(color: context.semanticColors.warning.fg)),
          if (r['mock'] == true) Text(l.officeMock, style: t.bodyMedium!.copyWith(color: context.semanticColors.danger.fg)),
          if (acc != null) ...[const SizedBox(height: Space.s8), FixGradeBadge(accuracyM: acc)],
        ],
      ),
    );
  }
}

/// The groups of today's collections (FR-MF-329), each with its own label and its own sum; never one total.
enum _ColGroup { posted, waiting, problem, voided }

_ColGroup _groupOf(Object? status) => switch (status) {
      'verified' || 'resolved_applied' => _ColGroup.posted,
      'received' => _ColGroup.waiting,
      'conflict' => _ColGroup.problem,
      _ => _ColGroup.voided, // voided, resolved_voided, resolved_refunded: not counted
    };

/// `/admin/collections` (FR-MF-329): today's collections that reached the office, read only, in four labelled groups:
/// জমা হয়েছে (verified / applied), যাচাইয়ের অপেক্ষায় (received), সমস্যা (conflict) and বাতিল বা ফেরত (not counted). Each
/// group shows its own sum and count; there is no single total (collections still on phones are not here). Gated by
/// `mf.collection.view` and `module.collections`; online only, nothing stored.
class AdminCollectionsTodayScreen extends ConsumerStatefulWidget {
  const AdminCollectionsTodayScreen({super.key});
  @override
  ConsumerState<AdminCollectionsTodayScreen> createState() => _AdminCollectionsTodayScreenState();
}

class _AdminCollectionsTodayScreenState extends ConsumerState<AdminCollectionsTodayScreen> {
  AdminResult<List<Json>>? _r;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    setState(() => _loading = true);
    final r = OfficeList.collections.allows(ref.read(accessProvider))
        ? await ref.read(adminServiceProvider).collectionsOn(ref.read(todayProvider))
        : const AdminResult<List<Json>>.err(AdminError.forbidden);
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
    final cs = Theme.of(context).colorScheme;
    final rows = _r?.data;
    final head = PageHead(kicker: '${l.officeTitle} · ${f.date(ref.watch(todayProvider))}', title: l.officeCollectionsToday);
    String label(_ColGroup g) => switch (g) {
          _ColGroup.posted => l.officeColPosted,
          _ColGroup.waiting => l.officeColWaiting,
          _ColGroup.problem => l.officeColProblem,
          _ColGroup.voided => l.officeColVoided,
        };
    StatusStyle tone(_ColGroup g) => switch (g) {
          _ColGroup.posted => context.semanticColors.success,
          _ColGroup.waiting => context.semanticColors.info,
          _ColGroup.problem => context.semanticColors.danger,
          _ColGroup.voided => StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh),
        };
    final List<Widget> body;
    if (_loading && rows == null) {
      body = [head, const LedgerSkeleton()];
    } else if (_r?.error != null) {
      body = [head, AdminErrorView(error: _r!.error!, onRetry: _reload)];
    } else if (rows!.isEmpty) {
      body = [head, EmptyState(icon: AloIcons.payments_rounded, title: l.officeCollectionsEmpty, body: '')];
    } else {
      final groups = {for (final g in _ColGroup.values) g: [for (final r in rows) if (_groupOf(r['status']) == g) r]};
      int sum(List<Json> xs) => xs.fold(0, (a, r) => a + ((r['amountPoisha'] as num?) ?? 0).toInt());
      body = [
        head,
        _HeadNote(l.officeCollectionsNote),
        // The three counted groups side by side, each with its own label (never one total).
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: FigureStrip(
            heavyTop: true,
            closed: true,
            figures: [
              for (final g in [_ColGroup.posted, _ColGroup.waiting, _ColGroup.problem])
                Figure.text(key: ValueKey('office-col-fig-${g.name}'), label: label(g), value: f.money(sum(groups[g]!)), color: g == _ColGroup.problem && groups[g]!.isNotEmpty ? tone(g).fg : null),
            ],
          ),
        ),
        for (final g in _ColGroup.values)
          if (groups[g]!.isNotEmpty) ...[
            SectionHeader(label(g), key: ValueKey('office-col-group-${g.name}'), count: f.num(groups[g]!.length), color: tone(g).fg),
            // The voided group's own sum (the counted groups' sums are the labelled figures above).
            if (g == _ColGroup.voided)
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
                child: Text(l.officeColSum(f.money(sum(groups[g]!)), f.num(groups[g]!.length)), key: const Key('office-col-voided-sum'), style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
              ),
            for (final (i, r) in groups[g]!.indexed) ...[
              if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
              _CollectionRow(r: r, group: g, tone: tone(g)),
            ],
          ],
      ];
    }
    return Scaffold(
      appBar: paperAppBar(context),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.only(bottom: Space.s48), children: body),
      ),
    );
  }
}

/// One collection of today in the office view: member, time · collector · receipt, the reason when it is a problem
/// or voided, and the amount in its column. A tap opens the member.
class _CollectionRow extends ConsumerWidget {
  const _CollectionRow({required this.r, required this.group, required this.tone});
  final Json r;
  final _ColGroup group;
  final StatusStyle tone;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final c = r['customer'] as Map?;
    final cid = (c?['id'] ?? r['customerId']) as String?;
    final member = _name(context, r['customer']).isNotEmpty ? _name(context, r['customer']) : _customerName(context, ref, cid);
    final at = DateTime.tryParse('${r['recordedAt']}');
    final meta = l.officeColMeta(at == null ? '' : f.time(at), _name(context, r['collector']), '${r['receiptNo'] ?? ''}');
    final reason = switch (group) {
      _ColGroup.problem => _conflictReason(l, r['conflictCode']),
      _ColGroup.voided when (r['void'] as Map?)?['reason'] is String => l.officeColVoidReason((r['void'] as Map)['reason'] as String),
      _ => null,
    };
    final counted = group != _ColGroup.voided;
    return ListTile(
      key: ValueKey('office-col-${r['id']}'),
      minTileHeight: Sizes.row2,
      contentPadding: const EdgeInsetsDirectional.only(start: Space.screen, end: Space.s12),
      onTap: cid == null ? null : () => context.push('/customers/$cid'),
      leading: _Mark(AloIcons.payments_rounded, tone),
      title: Text(member, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text([meta, ?reason].join('\n'), maxLines: 3, overflow: TextOverflow.ellipsis),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        MoneyText(
          ((r['amountPoisha'] as num?) ?? 0).toInt(),
          style: t.titleMedium!.copyWith(
            color: counted ? null : cs.onSurfaceVariant,
            decoration: counted ? null : TextDecoration.lineThrough,
          ),
        ),
        Icon(AloIcons.chevron_right_rounded, size: 20, color: cid == null ? Colors.transparent : cs.onSurfaceVariant),
      ]),
    );
  }
}
