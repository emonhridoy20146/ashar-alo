import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../l10n/app_localizations.dart';
import 'notifications_data.dart';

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
    return Scaffold(
      backgroundColor: cs.surfaceContainerLowest,
      appBar: AppBar(
        title: Text(l.notifTitle),
        backgroundColor: cs.surfaceContainer,
        actions: [if (p != null && p.unread > 0) TextButton(onPressed: _markAll, child: Text(l.notifMarkAll))],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading && p == null
            ? const Center(child: CircularProgressIndicator())
            : p == null || p.error != null
                ? ListView(children: [
                    EmptyState(
                      icon: p?.error == NotificationsError.offline ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
                      title: p?.error == NotificationsError.offline ? l.reportOffline : l.errorGeneric,
                      body: '',
                      action: OutlinedButton.icon(onPressed: _load, icon: const Icon(Icons.refresh_rounded), label: Text(l.actionRetry)),
                    ),
                  ])
                : p.items.isEmpty
                    ? ListView(children: [EmptyState(icon: Icons.notifications_none_rounded, title: l.notifEmpty, body: l.notifEmptyBody)])
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s16, Space.screen, Space.s32),
                        itemCount: p.items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: Space.cardGap),
                        itemBuilder: (_, i) {
                          final n = p.items[i];
                          return AppCard(
                            padding: EdgeInsets.zero,
                            onTap: () => _open(n),
                            child: ListTile(
                              minTileHeight: 64,
                              leading: Icon(n.read ? Icons.notifications_none_rounded : Icons.notifications_active_rounded, color: n.read ? cs.onSurfaceVariant : cs.primary),
                              title: Text(n.title, style: n.read ? t.bodyLarge : t.titleSmall),
                              subtitle: Text([if (n.body != null && n.body!.isNotEmpty) n.body!, f.dateTime(n.createdAt)].join('\n')),
                              isThreeLine: n.body != null && n.body!.isNotEmpty,
                            ),
                          );
                        },
                      ),
      ),
    );
  }
}
