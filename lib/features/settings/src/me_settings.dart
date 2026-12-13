import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/feature/feature_manifest.dart';
import '../../../core/format/digits.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/paper.dart';
import '../../../core/ui/refreshable.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth.dart';

/// The "আরও" (More) tab: who is signed in, the entries features publish (attendance, leave, notices, sync…) as one
/// list of ledger rows, settings and sign-out (FR-M-011, FR-M-016).
class MeScreen extends ConsumerWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final user = ref.watch(sessionProvider).user;
    final access = ref.watch(accessProvider);
    final entries = [
      for (final m in ref.watch(featureManifestsProvider))
        if (access.flag(m.flag))
          for (final e in m.meEntries)
            if ((e.permission == null || access.can(e.permission!)) && (e.visible?.call(ref) ?? true)) e,
    ]..sort((a, b) => a.order.compareTo(b.order));
    final name = user?.name.of(lang) ?? '';

    return Scaffold(
      // Pull down: a sync refreshes what the entries show (attendance, notices…).
      body: PullToRefresh(
        child: CustomScrollView(physics: const AlwaysScrollableScrollPhysics(), slivers: [
          SliverToBoxAdapter(
            child: PageHead(
              kicker: ref.watch(fmtProvider).date(ref.watch(clockProvider).businessDate(), withYear: true),
              title: l.navMore,
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s20),
            ),
          ),
          // Who is signed in: a plain line on the paper, closed by an ink rule like the head of a ledger page.
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.screen),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  Container(
                    width: Space.s48,
                    height: Space.s48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: cs.primary, shape: BoxShape.circle),
                    child: ExcludeSemantics(
                      child: Text(name.isEmpty ? '?' : name.characters.first, textScaler: TextScaler.noScaling, style: t.titleLarge!.copyWith(color: cs.onPrimary)),
                    ),
                  ),
                  const SizedBox(width: Space.s16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(name, style: t.titleLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
                      if (user != null && user.employeeCode.isNotEmpty) Text(l.meStaffCode(user.employeeCode), style: AppTheme.tabular(t.bodyMedium!).copyWith(color: cs.onSurfaceVariant)),
                    ]),
                  ),
                ]),
                const SizedBox(height: Space.s16),
                Container(height: 1.5, color: cs.onSurface),
              ]),
            ),
          ),
          // What the features publish, as one list of ledger rows.
          if (entries.isNotEmpty) ...[
            SliverToBoxAdapter(child: SectionHeader(l.settingsSectionWork)),
            SliverList.separated(
              itemCount: entries.length,
              separatorBuilder: (_, _) => const LedgerRule(),
              itemBuilder: (c, i) => entries[i].builder(c),
            ),
          ],
          SliverToBoxAdapter(child: SectionHeader(l.settingsSectionAccount)),
          SliverToBoxAdapter(
            child: LedgerRow(
              key: const Key('me-settings'),
              icon: AloIcons.settings_rounded,
              title: l.meSettings,
              subtitle: l.settingsMeHint,
              onTap: () => context.push('/settings'),
            ),
          ),
          const SliverToBoxAdapter(child: LedgerRule()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s24, Space.screen, 0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: cs.error,
                    minimumSize: const Size(Sizes.minTarget, Sizes.minTarget),
                    side: BorderSide(color: cs.error.withValues(alpha: 0.5)),
                  ),
                  onPressed: () => confirmLogout(context, ref),
                  icon: const Icon(AloIcons.logout_rounded, size: 20),
                  label: Text(l.meLogout),
                ),
              ),
            ),
          ),
          // Room for the floating dock.
          const SliverToBoxAdapter(child: SizedBox(height: Sizes.dock + Space.s48)),
        ]),
      ),
    );
  }
}

/// Sign-out is blocked while anything (outbox or photos) is unsent.
Future<void> confirmLogout(BuildContext context, WidgetRef ref) async {
  final l = AppLocalizations.of(context);
  final f = ref.read(fmtProvider);
  final unsynced = await ref.read(outboxReaderProvider).unsyncedCount();
  if (!context.mounted) return;
  if (unsynced > 0) {
    await showDialog<void>(
      context: context,
      builder: (d) => AlertDialog(
        icon: const Icon(AloIcons.cloud_upload_rounded),
        title: Text(l.logoutTitle),
        content: Text(l.logoutBlocked(f.num(unsynced))),
        actions: [
          TextButton(onPressed: () => Navigator.of(d).pop(), child: Text(l.actionCancel)),
          FilledButton(
            onPressed: () {
              Navigator.of(d).pop();
              ref.read(syncEngineProvider).syncNow();
            },
            child: Text(l.actionSyncNow),
          ),
        ],
      ),
    );
    return;
  }
  final ok = await showDialog<bool>(
    context: context,
    builder: (d) => AlertDialog(
      title: Text(l.logoutTitle),
      content: Text(l.logoutConfirm),
      actions: [
        TextButton(onPressed: () => Navigator.of(d).pop(false), child: Text(l.actionCancel)),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Theme.of(d).colorScheme.error),
          onPressed: () => Navigator.of(d).pop(true),
          child: Text(l.logoutButton),
        ),
      ],
    ),
  );
  if (ok == true) {
    try {
      await ref.read(sessionProvider.notifier).logout();
    } on StateError {
      // Something was saved between the check and now: keep everything.
    }
  }
}

/// What a role is called (contract `Role`); one this app does not know shows as its key.
String roleLabel(AppLocalizations l, String role) => switch (role) {
      'field_staff' => l.roleFieldStaff,
      'branch_manager' => l.roleBranchManager,
      'area_manager' => l.roleAreaManager,
      'super_admin' => l.roleSuperAdmin,
      'viewer' => l.roleViewer,
      _ => role,
    };

/// Settings (FR-M-084, design guide §5.7, v2 2026-11-26): six sections (Account, Work, Location & battery,
/// Display & language, Privacy, Help & about) of uniform ledger rows: mark, title, one-line hint, current value.
/// A choice opens a sheet of radio rows and applies at once. Features add their rows through the manifest
/// (`settingsRows`), so a module that is off leaves none. Local only: no pull to refresh.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final p = ref.watch(uiPrefsProvider);
    final ctrl = ref.read(uiPrefsProvider.notifier);
    final device = ref.watch(deviceIdentityProvider);
    final f = ref.watch(fmtProvider);
    final access = ref.watch(accessProvider);
    final user = ref.watch(sessionProvider).user;
    final lang = Localizations.localeOf(context).languageCode;
    final given = [
      for (final m in ref.watch(featureManifestsProvider))
        if (access.flag(m.flag))
          for (final r in m.settingsRows)
            if ((r.permission == null || access.can(r.permission!)) && (r.visible?.call(ref) ?? true)) r,
    ]..sort((a, b) => a.order.compareTo(b.order));
    List<Widget> from(SettingsSection s) => [
          for (final r in given)
            if (r.section == s)
              _SettingsRow(
                key: ValueKey('settings-${r.id}'),
                icon: r.icon,
                title: r.title(l),
                hint: r.hint?.call(l),
                value: r.value?.call(ref, l, f),
                onTap: r.route == null ? null : () => context.push(r.route!),
              ),
        ];
    final languages = {'bn': l.settingsLanguageBn, 'en': l.settingsLanguageEn};
    final digits = {DigitStyle.bangla: l.settingsDigitsBn, DigitStyle.latin: l.settingsDigitsEn};
    final themes = {ThemeMode.system: l.settingsThemeSystem, ThemeMode.light: l.settingsThemeLight, ThemeMode.dark: l.settingsThemeDark};

    final sections = <(String, List<Widget>)>[
      (
        l.settingsSectionAccount,
        [
          if (user != null)
            _SettingsRow(
              key: const ValueKey('settings-profile'),
              icon: AloIcons.person_rounded,
              title: user.name.of(lang),
              hint: [if (user.employeeCode.isNotEmpty) l.meStaffCode(user.employeeCode), roleLabel(l, user.role)].join(' · '),
            ),
          ...from(SettingsSection.account),
          _SettingsRow(
            key: const ValueKey('settings-logout'),
            icon: AloIcons.logout_rounded,
            danger: true,
            title: l.meLogout,
            hint: l.settingsLogoutHint,
            onTap: () => confirmLogout(context, ref),
          ),
        ],
      ),
      (l.settingsSectionWork, from(SettingsSection.work)),
      (l.settingsSectionLocation, from(SettingsSection.locationBattery)),
      (
        l.settingsSectionDisplay,
        [
          _SettingsRow(
            key: const ValueKey('settings-language'),
            icon: AloIcons.translate_rounded,
            title: l.settingsLanguage,
            hint: l.settingsLanguageHint,
            value: languages[p.language] ?? p.language,
            onTap: () => _pickOne<String>(context, title: l.settingsLanguage, current: p.language, options: languages, onPick: (v) => ctrl.update(p.copyWith(language: v))),
          ),
          _SettingsRow(
            key: const ValueKey('settings-digits'),
            icon: AloIcons.pin_rounded,
            title: l.settingsDigits,
            hint: l.settingsDigitsHint,
            value: digits[p.digits],
            onTap: () => _pickOne<DigitStyle>(context, title: l.settingsDigits, current: p.digits, options: digits, onPick: (v) => ctrl.update(p.copyWith(digits: v))),
          ),
          _SettingsRow(
            key: const ValueKey('settings-theme'),
            icon: AloIcons.dark_mode_rounded,
            title: l.settingsTheme,
            hint: l.settingsThemeHint,
            value: themes[p.themeMode],
            onTap: () => _pickOne<ThemeMode>(context, title: l.settingsTheme, current: p.themeMode, options: themes, onPick: (v) => ctrl.update(p.copyWith(themeMode: v))),
          ),
          _SettingsRow(
            key: const ValueKey('settings-contrast'),
            icon: AloIcons.wb_sunny_rounded,
            title: l.settingsHighContrastTitle,
            hint: l.settingsHighContrastHint,
            toggle: p.highContrast,
            onToggle: (v) => ctrl.update(p.copyWith(highContrast: v)),
          ),
          ...from(SettingsSection.display),
        ],
      ),
      (
        l.settingsSectionPrivacy,
        [
          _SettingsRow(
            key: const ValueKey('settings-privacy'),
            icon: AloIcons.privacy_tip_rounded,
            title: l.settingsPrivacy,
            hint: l.consentTitle,
            onTap: () => _showPrivacy(context),
          ),
          ...from(SettingsSection.privacy),
        ],
      ),
      (
        l.settingsSectionAbout,
        [
          ...from(SettingsSection.about),
          _SettingsRow(key: const ValueKey('settings-version'), icon: AloIcons.info_rounded, title: l.settingsAbout, hint: l.appName, value: f.num(device.appVersion)),
          _SettingsRow(
            key: const ValueKey('settings-device'),
            icon: AloIcons.phone_android_rounded,
            title: l.settingsDeviceTitle,
            hint: l.settingsDeviceHint,
            value: device.deviceId.substring(0, device.deviceId.length.clamp(0, 8)),
            mono: true,
          ),
          _SettingsRow(
            key: const ValueKey('settings-server'),
            icon: AloIcons.dns_rounded,
            title: l.settingsServerTitle,
            hint: l.settingsServerHint,
            value: ref.watch(envProvider).isDemo ? l.settingsServerDemo : l.settingsServerLive,
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: paperAppBar(context),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.s48),
        children: [
          PageHead(kicker: l.navMore, title: l.settingsTitle, padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, 0)),
          for (final (title, rows) in sections)
            if (rows.isNotEmpty) ...[
              SectionHeader(title),
              LedgerRows(children: rows),
            ],
        ],
      ),
    );
  }
}

/// A settings row: the mark, the title, a one-line hint, the current value and a chevron when it opens something;
/// or a switch. A ledger row on the paper, 68 dp at least. [danger] is the sign-out look.
class _SettingsRow extends StatelessWidget {
  const _SettingsRow({super.key, required this.icon, required this.title, this.hint, this.value, this.onTap, this.toggle, this.onToggle, this.danger = false, this.mono = false});
  final IconData icon;
  final String title;
  final String? hint;
  final String? value;
  final VoidCallback? onTap;
  final bool? toggle;
  final ValueChanged<bool>? onToggle;
  final bool danger;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    if (toggle != null) {
      return MergeSemantics(
        child: InkWell(
          onTap: () => onToggle?.call(!toggle!),
          child: LedgerRow(icon: icon, title: title, subtitle: hint, trailing: Switch(value: toggle!, onChanged: onToggle)),
        ),
      );
    }
    return LedgerRow(icon: icon, title: title, subtitle: hint, value: value, onTap: onTap, danger: danger, mono: mono);
  }
}

/// A choice of a settings row: a sheet of radio rows; a tap applies it and closes the sheet.
Future<void> _pickOne<T>(BuildContext context, {required String title, required T current, required Map<T, String> options, required ValueChanged<T> onPick}) =>
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (sheet) {
        final t = Theme.of(sheet).textTheme;
        final cs = Theme.of(sheet).colorScheme;
        return SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(padding: const EdgeInsets.fromLTRB(Space.s24, 0, Space.s24, Space.s8), child: Text(title, style: t.titleLarge)),
            for (final e in options.entries)
              ListTile(
                key: ValueKey('settings-option-${e.key}'),
                minTileHeight: Sizes.primaryButton,
                leading: Icon(e.key == current ? AloIcons.radio_button_checked_rounded : AloIcons.radio_button_unchecked_rounded, color: e.key == current ? cs.primary : cs.outline),
                title: Text(e.value, style: t.bodyLarge),
                onTap: () {
                  Navigator.of(sheet).pop();
                  onPick(e.key);
                },
              ),
            const SizedBox(height: Space.s8),
          ]),
        );
      },
    );

void _showPrivacy(BuildContext context) {
  final l = AppLocalizations.of(context);
  final t = Theme.of(context).textTheme;
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      builder: (_, sc) => ListView(
        controller: sc,
        padding: const EdgeInsets.all(Space.s24),
        children: [
          Text(l.consentTitle, style: t.titleLarge),
          const SizedBox(height: Space.s12),
          for (final s in [l.consentIntro, l.consentDutyOnly, l.consentWhy, l.consentVisible, l.consentPhotos, l.consentRetention, l.consentMembers])
            Padding(padding: const EdgeInsets.only(bottom: Space.s12), child: Text(s, style: t.bodyLarge)),
        ],
      ),
    ),
  );
}
