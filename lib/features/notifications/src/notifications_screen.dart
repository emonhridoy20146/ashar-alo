import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart' show clockProvider;
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../l10n/app_localizations.dart';
import 'notifications_data.dart';
import '../../../core/ui/paper.dart';

/// `/notifications`: the server's notifications, newest first; a tap marks one read and opens what it points at.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});
  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  NotificationsPage? _page;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final p = await ref.read(notificationsServiceProvider).load();
    if (!mounted) return;
    setState(() {
      _page = p;
      _loading = false;
    });
  }

  Future<void> _open(AppNotification n) async {
    if (!n.read) {
      await ref.read(notificationsServiceProvider).markRead(ids: [n.id]);
    }
    if (!mounted) return;
    final link = n.link;
    if (link != null && link.startsWith('/')) {
      await context.push(link);
    }
    if (mounted) unawaited(_load());
  }

  Future<void> _markAll() async {
    await ref.read(notificationsServiceProvider).markRead(all: true);
    if (mounted) unawaited(_load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final p = _page;
    final offline = p?.error == NotificationsError.offline;
    final head = PageHead(kicker: f.date(ref.watch(clockProvider).businessDate(), withYear: true), title: l.notifTitle);
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (p != null && p.unread > 0) TextButton(onPressed: _markAll, child: Text(l.notifMarkAll)),
          const SizedBox(width: Space.s8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading && p == null
            // Row skeletons while the first page loads.
            ? ListView(physics: const AlwaysScrollableScrollPhysics(), children: [head, const LedgerSkeleton()])
            : p == null || p.error != null
                ? ListView(physics: const AlwaysScrollableScrollPhysics(), children: [
                    head,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                      child: InfoBanner(
                        icon: offline ? AloIcons.wifi_off_rounded : AloIcons.error_outline_rounded,
                        tone: offline ? BannerTone.warning : BannerTone.danger,
                        text: offline ? l.reportOffline : l.errorGeneric,
                      ),
                    ),
                    const SizedBox(height: Space.s12),
                    Center(child: OutlinedButton.icon(onPressed: _load, icon: const Icon(AloIcons.refresh_rounded), label: Text(l.actionRetry))),
                  ])
                : p.items.isEmpty
                    ? ListView(physics: const AlwaysScrollableScrollPhysics(), children: [
                        head,
                        EmptyState(icon: AloIcons.notifications_none_rounded, title: l.notifEmpty, body: l.notifEmptyBody),
                      ])
                    // Ledger rows on the paper: an unread one carries the bell in pine and a heavier title.
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: Space.s32),
                        itemCount: p.items.length + 1,
                        separatorBuilder: (_, i) => i == 0 ? const SizedBox.shrink() : const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                        itemBuilder: (_, i) {
                          if (i == 0) return head;
                          final n = p.items[i - 1];
                          final hasBody = n.body != null && n.body!.isNotEmpty;
                          return InkWell(
                            onTap: () => _open(n),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(minHeight: Sizes.row2),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
                                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: Space.s2),
                                    child: Icon(n.read ? AloIcons.notifications_none_rounded : AloIcons.notifications_active_rounded, size: 22, color: n.read ? cs.onSurfaceVariant : cs.primary),
                                  ),
                                  const SizedBox(width: Space.s12),
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(n.title, style: n.read ? t.bodyLarge : t.titleSmall),
                                      if (hasBody) Text(n.body!, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                                      const SizedBox(height: Space.s2),
                                      Text(f.dateTime(n.createdAt), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                                    ]),
                                  ),
                                ]),
                              ),
                            ),
                          );
                        },
                      ),
      ),
    );
  }
}
