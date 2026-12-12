import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/refreshable.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import 'notices_data.dart';

/// Read state as colour + icon + label (design guide §3: never colour alone).
class NoticeReadChip extends StatelessWidget {
  const NoticeReadChip({super.key, required this.notice});
  final Notice notice;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final (st, icon, label) = notice.read
        ? (AppStatus.paid, AloIcons.done_all_rounded, l.noticeRead)
        : notice.row.requireAck
            ? (AppStatus.dueToday, AloIcons.mark_email_unread_rounded, l.noticeMustRead)
            : (AppStatus.returned, AloIcons.mark_email_unread_rounded, l.noticeUnread);
    return StatusPill(icon: icon, label: label, status: st);
  }
}

/// The head of a page on the paper: a small kicker and a large Anek title (design guide §2.6).
class _PageHead extends StatelessWidget {
  const _PageHead({required this.kicker, required this.title});
  final String kicker;
  final String title;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(kicker, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
        Semantics(header: true, child: Text(title, style: t.headlineLarge)),
      ]),
    );
  }
}

/// `/notices`: every notice from the office, newest first.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final notices = ref.watch(noticesProvider).value ?? const <Notice>[];
    final unread = notices.where((n) => !n.read).length;
    final head = _PageHead(kicker: unread > 0 ? l.noticesUnreadCount(f.num(unread)) : l.noticesAllRead, title: l.noticesTitle);
    return Scaffold(
      appBar: AppBar(),
      body: PullToRefresh(
        child: notices.isEmpty
            ? PullableFill(
                alignment: Alignment.topCenter,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  head,
                  EmptyState(icon: AloIcons.campaign_rounded, title: l.noticesEmpty, body: l.noticesEmptyBody),
                ]),
              )
            // Ledger rows on the paper, newest first, divided by hairlines.
            : ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(bottom: Space.s32),
                itemCount: notices.length + 1,
                separatorBuilder: (_, i) => i == 0 ? const SizedBox.shrink() : const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                itemBuilder: (_, i) => i == 0 ? head : _NoticeTile(notice: notices[i - 1]),
              ),
      ),
    );
  }
}

class _NoticeTile extends ConsumerWidget {
  const _NoticeTile({required this.notice});
  final Notice notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    return InkWell(
      onTap: () => context.push('/notices/${notice.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(notice.title(lang), style: notice.read ? t.titleMedium!.copyWith(color: cs.onSurfaceVariant) : t.titleMedium),
          const SizedBox(height: Space.s2),
          Text(notice.body(lang), maxLines: 2, overflow: TextOverflow.ellipsis, style: t.bodyMedium),
          const SizedBox(height: Space.s8),
          Wrap(spacing: Space.s8, runSpacing: Space.s4, crossAxisAlignment: WrapCrossAlignment.center, children: [
            NoticeReadChip(notice: notice),
            Text(
              [if (notice.row.senderName?.isNotEmpty == true) notice.row.senderName!, f.dateTime(notice.row.createdAt)].join(' · '),
              style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant),
            ),
          ]),
        ]),
      ),
    );
  }
}

/// `/notices/:id`: the whole notice and the "পড়েছি" button.
class NoticeDetailScreen extends ConsumerWidget {
  const NoticeDetailScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final n = ref.watch(noticeProvider(id)).value;
    if (n == null) {
      return Scaffold(appBar: AppBar(), body: PullToRefresh(child: PullableFill(child: Text(l.noticesEmpty))));
    }
    final s = context.semanticColors;
    return Scaffold(
      appBar: AppBar(),
      body: PullToRefresh(
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s32),
          children: [
            // A letter on the paper: who and when as the kicker, the subject as the title, a rule, then the words.
            Text(
              [l.noticeTitle, if (n.row.senderName?.isNotEmpty == true) l.noticeFrom(n.row.senderName!), f.dateTime(n.row.createdAt)].join(' · '),
              style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: Space.s4),
            Semantics(header: true, child: Text(n.title(lang), style: t.headlineMedium)),
            const SizedBox(height: Space.s12),
            Align(alignment: AlignmentDirectional.centerStart, child: NoticeReadChip(notice: n)),
            const SizedBox(height: Space.s16),
            Container(height: 1.5, color: cs.onSurface),
            const SizedBox(height: Space.s16),
            SelectableText(n.body(lang), style: t.bodyLarge),
            if (n.read) ...[
              const SizedBox(height: Space.s24),
              InfoBanner(
                icon: n.readNotSent ? AloIcons.cloud_upload_rounded : AloIcons.done_all_rounded,
                tone: n.readNotSent ? BannerTone.info : BannerTone.success,
                text: n.readNotSent ? l.noticeReadQueued(f.dateTime(n.row.ackedAt!)) : l.noticeReadAt(f.dateTime(n.row.ackedAt!)),
              ),
            ],
            if (n.row.ackState == 'failed') ...[
              const SizedBox(height: Space.s8),
              Text(l.noticeReadFailed, style: t.bodyMedium!.copyWith(color: s.danger.fg)),
            ],
          ],
        ),
      ),
      bottomNavigationBar: n.read
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s12),
                child: SizedBox(
                  height: Sizes.primaryButton,
                  child: FilledButton.icon(
                    onPressed: () async {
                      await ref.read(noticeServiceProvider).markRead(id);
                      if (context.mounted) showAppSnack(context, l.noticeThanks);
                    },
                    icon: const Icon(AloIcons.done_all_rounded),
                    label: Text(l.noticeMarkRead),
                  ),
                ),
              ),
            ),
    );
  }
}

/// Today: the office asked for a confirmation that is not given yet.
class NoticesTodayBanner extends ConsumerWidget {
  const NoticesTodayBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final must = ref.watch(mustReadNoticesProvider);
    if (must.isEmpty) return const SizedBox.shrink();
    return InfoBanner(
      icon: AloIcons.campaign_rounded,
      tone: BannerTone.warning,
      text: must.length == 1 ? l.todayNoticeOne(must.first.title(lang)) : l.todayNoticeMany(f.num(must.length)),
      onTap: () => context.push(must.length == 1 ? '/notices/${must.first.id}' : '/notices'),
    );
  }
}

/// Me: notices with the unread count.
class NoticesMeEntry extends ConsumerWidget {
  const NoticesMeEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final n = ref.watch(unreadNoticesProvider).length;
    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () => context.push('/notices'),
      child: ListTile(
        minTileHeight: 64,
        leading: const Icon(AloIcons.campaign_rounded),
        title: Text(l.noticesTitle),
        subtitle: Text(n > 0 ? l.noticesUnreadCount(f.num(n)) : l.noticesAllRead),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          if (n > 0) Badge(label: Text(f.num(n))),
          const SizedBox(width: Space.s8),
          const Icon(AloIcons.chevron_right_rounded, size: 20),
        ]),
      ),
    );
  }
}
