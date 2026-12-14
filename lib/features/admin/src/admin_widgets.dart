import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../l10n/app_localizations.dart';
import 'admin_data.dart';

/// One line that opens an admin list: a plain ledger row on the paper (the hub rules them off itself).
class AdminLinkTile extends StatelessWidget {
  const AdminLinkTile({super.key, required this.icon, required this.label, required this.route});
  final IconData icon;
  final String label;
  final String route;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      minTileHeight: Sizes.row2 - Space.s8,
      leading: Icon(icon, color: cs.primary),
      title: Text(label),
      trailing: Icon(AloIcons.chevron_right_rounded, color: cs.onSurfaceVariant, size: 20),
      onTap: () => context.push(route),
    );
  }
}

/// The words for why an office read or decision did not go through, in the user's language.
String adminErrorText(AppLocalizations l, AdminError e) => switch (e) {
      AdminError.offline => l.reportOffline,
      AdminError.forbidden => l.officeNotAllowed,
      AdminError.notFound => l.officeGone,
      AdminError.failed => l.errorGeneric,
    };

/// Why an online read gave nothing, with a retry: a notice in the tone of the cause (no internet: warning; not
/// allowed: info, no retry, asking again would not help; failed: danger) and the retry as a pill under it.
class AdminErrorView extends StatelessWidget {
  const AdminErrorView({super.key, required this.error, required this.onRetry});
  final AdminError error;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final (icon, tone) = switch (error) {
      AdminError.offline => (AloIcons.wifi_off_rounded, BannerTone.warning),
      AdminError.forbidden => (AloIcons.lock_outline_rounded, BannerTone.info),
      AdminError.notFound => (AloIcons.info_outline_rounded, BannerTone.info),
      AdminError.failed => (AloIcons.error_outline_rounded, BannerTone.danger),
    };
    final title = adminErrorText(l, error);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        InfoBanner(icon: icon, text: title, tone: tone),
        if (error != AdminError.forbidden) ...[
          const SizedBox(height: Space.s12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.tonalIcon(
              style: FilledButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
              onPressed: onRetry,
              icon: const Icon(AloIcons.refresh_rounded),
              label: Text(l.actionRetry),
            ),
          ),
        ],
      ]),
    );
  }
}
