import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui/common.dart';
import '../../../l10n/app_localizations.dart';
import 'admin_data.dart';

/// One line that opens an admin list.
class AdminLinkTile extends StatelessWidget {
  const AdminLinkTile({super.key, required this.icon, required this.label, required this.route});
  final IconData icon;
  final String label;
  final String route;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: AppCard(
          padding: EdgeInsets.zero,
          onTap: () => context.push(route),
          child: ListTile(minTileHeight: 56, leading: Icon(icon), title: Text(label), trailing: const Icon(Icons.chevron_right_rounded)),
        ),
      );
}

/// Why an online read gave nothing, with a retry.
class AdminErrorView extends StatelessWidget {
  const AdminErrorView({super.key, required this.error, required this.onRetry});
  final AdminError error;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final (icon, title) = switch (error) {
      AdminError.offline => (Icons.wifi_off_rounded, l.reportOffline),
      AdminError.forbidden => (Icons.lock_outline_rounded, l.reportNotAllowed),
      AdminError.failed => (Icons.error_outline_rounded, l.errorGeneric),
    };
    return EmptyState(
      icon: icon,
      title: title,
      body: '',
      action: error == AdminError.forbidden ? null : OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded), label: Text(l.actionRetry)),
    );
  }
}
