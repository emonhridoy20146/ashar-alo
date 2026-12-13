import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/field_api.dart';
import '../../../core/auth/pin.dart';
import '../../../core/format/digits.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/time/clock.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/busy.dart';
import '../../../core/ui/amount_keypad.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/password_field.dart';
import '../../../l10n/app_localizations.dart';
import 'session_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  LoginFailure? _failure;

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _failure = null;
    });
    try {
      await ref.read(sessionProvider.notifier).login(toLatinDigits(_phone.text), _password.text);
    } on LoginFailure catch (f) {
      if (mounted) setState(() => _failure = f);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final s = ref.watch(sessionProvider);
    final demo = ref.watch(envProvider).isDemo;
    // FR-M-097: opened from "PIN ভুলে গেছেন?" on a phone with a PIN: a way back, also with Android back.
    final toPin = s.canReturnToPin;
    return PopScope(
      canPop: !toPin,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && toPin) ref.read(sessionProvider.notifier).backToPin();
      },
      child: Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The wordmark at the top of the hero already says the company name once; the title says what to do here.
            BrandHero(title: l.loginHeroTitle, subtitle: l.loginSubtitle, height: 300),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.s24, Space.s24, Space.s24, Space.s32),
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (s.lockedOut) ...[
                      const SizedBox(height: Space.s16),
                      InfoBanner(icon: AloIcons.lock_clock_rounded, text: l.pinLockedOut, tone: BannerTone.warning),
                    ],
                    const SizedBox(height: Space.s24),
                    TextField(
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      autofillHints: const [AutofillHints.telephoneNumber],
                      textInputAction: TextInputAction.next,
                      style: t.bodyLarge,
                      decoration: InputDecoration(labelText: l.loginPhone, prefixIcon: const Icon(AloIcons.phone_iphone_rounded)),
                    ),
                    const SizedBox(height: Space.s16),
                    PasswordField(
                      key: const Key('login-password'),
                      controller: _password,
                      label: l.loginPassword,
                      prefixIcon: const Icon(AloIcons.key_rounded),
                      autofillHints: const [AutofillHints.password],
                      onSubmitted: (_) => _submit(),
                    ),
                    if (_failure case final f?) ...[
                      const SizedBox(height: Space.s16),
                      InfoBanner(
                        key: const ValueKey('login-failure'),
                        icon: f.error == LoginError.deviceNotApproved ? AloIcons.hourglass_top_rounded : AloIcons.error_outline_rounded,
                        text: loginFailureText(f, l, ref.read(fmtProvider), ref.read(clockProvider)),
                        // A new phone waiting for the office is a normal step, not an error.
                        tone: f.error == LoginError.deviceNotApproved ? BannerTone.info : BannerTone.danger,
                      ),
                      if (f.error == LoginError.deviceNotApproved) ...[
                        if (f.requestId case final id?) ...[
                          const SizedBox(height: Space.s8),
                          SelectableText(l.loginDeviceRequestId(id), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                        ],
                        const SizedBox(height: Space.s8),
                        OutlinedButton.icon(
                          onPressed: _busy ? null : _submit,
                          icon: const Icon(AloIcons.refresh_rounded),
                          label: Text(l.loginRetry),
                        ),
                      ],
                    ],
                    const SizedBox(height: Space.s24),
                    FilledButton(
                      onPressed: _busy ? null : _submit,
                      child: _busy
                          ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5))
                          : Text(l.loginButton),
                    ),
                    if (toPin) ...[
                      const SizedBox(height: Space.s8),
                      TextButton.icon(
                        key: const Key('login-back-to-pin'),
                        onPressed: _busy ? null : () => ref.read(sessionProvider.notifier).backToPin(),
                        icon: const Icon(AloIcons.pin_rounded),
                        label: Text(l.loginWithPin),
                      ),
                    ],
                    if (demo) ...[
                      const SizedBox(height: Space.s16),
                      Text(l.loginDemoHint, textAlign: TextAlign.center, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                    ],
                    // The footer: a horizon line and the society's full legal name (design guide §1).
                    const SizedBox(height: Space.s48),
                    Container(height: 1.5, color: cs.outline),
                    const SizedBox(height: Space.s4 + 2),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: Space.s48), child: Container(height: 1.5, color: cs.outlineVariant)),
                    const SizedBox(height: Space.s16),
                    Text(l.orgFullName, key: const Key('login-org-name'), textAlign: TextAlign.center, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

/// The words for a failed login (owner report 2026-11-24). The unlock time is
/// Dhaka time: only the time on the same Dhaka day, otherwise date and time.
String loginFailureText(LoginFailure f, AppLocalizations l, Fmt fmt, Clock clock) => switch (f.error) {
      LoginError.invalid => l.loginErrorInvalid,
      LoginError.network => l.loginErrorNetwork,
      LoginError.locked => switch ((f.until, f.networkLock)) {
          (null, false) => l.loginErrorLockedNoTime,
          (null, true) => l.loginErrorLockedIpNoTime,
          (final u?, final ip) => (ip ? l.loginErrorLockedIp : l.loginErrorLocked)(
              businessDateOf(u) == businessDateOf(clock.nowUtc()) ? fmt.time(u) : fmt.dateTime(u),
            ),
        },
      LoginError.deviceNotApproved => l.loginDeviceNotApproved,
      LoginError.otherUserUnsynced => l.loginErrorOtherUserUnsynced,
      LoginError.forbidden => l.loginErrorForbidden(f.code ?? 'HTTP_403'),
      LoginError.other => l.errorGeneric,
    };

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});
  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _cur = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  String? _error;
  bool _busy = false;

  Future<void> _submit() async {
    final l = AppLocalizations.of(context);
    if (_new.text.length < 8) return setState(() => _error = l.changePasswordTooShort);
    if (_new.text != _confirm.text) return setState(() => _error = l.changePasswordMismatch);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(sessionProvider.notifier).changePassword(_cur.text, _new.text);
    } on ApiException catch (e) {
      setState(() => _error = e.isNetwork ? l.changePasswordOnline : (const {'INVALID_CREDENTIALS', 'WRONG_PASSWORD'}.contains(e.problem?.code) ? l.changePasswordWrong : l.errorGeneric));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Like the login page: the lockup, the headline and one line, straight on the paper.
            BrandHero(title: l.changePasswordTitle, subtitle: l.changePasswordBody),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.s24, Space.s8, Space.s24, Space.s32),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                PasswordField(key: const Key('pw_cur'), controller: _cur, label: l.changePasswordCurrent, prefixIcon: const Icon(AloIcons.key_rounded)),
                const SizedBox(height: Space.s16),
                PasswordField(key: const Key('pw_new'), controller: _new, label: l.changePasswordNew, prefixIcon: const Icon(AloIcons.password_rounded)),
                const SizedBox(height: Space.s16),
                PasswordField(key: const Key('pw_confirm'), controller: _confirm, label: l.changePasswordConfirm, prefixIcon: const Icon(AloIcons.password_rounded)),
                if (_error != null) ...[
                  const SizedBox(height: Space.s16),
                  InfoBanner(icon: AloIcons.error_outline_rounded, text: _error!, tone: BannerTone.danger),
                ],
                const SizedBox(height: Space.s24),
                FilledButton(onPressed: _busy ? null : _submit, child: BusyLabel(busy: _busy, label: l.actionContinue)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

/// PIN setup (enter twice) and unlock share this screen.
class PinScreen extends ConsumerStatefulWidget {
  const PinScreen({super.key, required this.setup});
  final bool setup;
  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen> {
  String _pin = '';
  String? _first;
  String? _error;
  bool _busy = false;

  Future<void> _digit(String d) async {
    if (_busy || _pin.length >= 4) return;
    setState(() {
      _pin += d;
      _error = null;
    });
    if (_pin.length < 4) return;
    final l = AppLocalizations.of(context);
    final c = ref.read(sessionProvider.notifier);
    if (widget.setup) {
      if (_first == null) {
        if (isWeakPin(_pin)) {
          setState(() {
            _error = l.pinWeak;
            _pin = '';
          });
          return;
        }
        setState(() {
          _first = _pin;
          _pin = '';
        });
        return;
      }
      if (_first != _pin) {
        setState(() {
          _error = l.pinMismatch;
          _first = null;
          _pin = '';
        });
        return;
      }
      setState(() => _busy = true);
      await c.setPin(_pin);
      return;
    }
    setState(() => _busy = true);
    final ok = await c.unlock(_pin);
    if (!mounted) return;
    if (!ok) {
      final left = maxPinFailures - ref.read(sessionProvider).pinFailures;
      setState(() {
        _busy = false;
        _pin = '';
        _error = left > 0 ? l.pinWrong(left) : l.pinLockedOut;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final user = ref.watch(sessionProvider).user;
    final lang = Localizations.localeOf(context).languageCode;
    final title = widget.setup ? (_first == null ? l.pinSetupTitle : l.pinConfirmTitle) : l.pinUnlockTitle;
    final status = SizedBox(
      height: 48,
      child: Center(
        child: _busy && _error == null
            ? Row(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.5)),
                const SizedBox(width: Space.s12),
                Flexible(child: Text(l.pinChecking, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))),
              ])
            : (_error == null ? null : Text(_error!, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: t.bodyMedium!.copyWith(color: cs.error, fontWeight: FontWeight.w600))),
      ),
    );
    return Scaffold(
      body: SafeArea(
        top: false,
        // The headline at the top like the login page, the pad at the thumb. On a short phone the page scrolls.
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  BrandHero(
                    title: title,
                    subtitle: widget.setup ? l.pinSetupBody : (user == null ? null : l.pinUnlockGreeting(user.name.of(lang))),
                  ),
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: Space.s24), child: status),
                    PinPad(
                      length: _pin.length,
                      value: _pin,
                      error: _error != null,
                      onDigit: _digit,
                      onBackspace: () => setState(() => _pin = _pin.isEmpty ? '' : _pin.substring(0, _pin.length - 1)),
                    ),
                    if (!widget.setup)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Space.s16),
                        child: TextButton(
                          onPressed: () => ref.read(sessionProvider.notifier).usePassword(),
                          child: Text(l.pinForgot, textAlign: TextAlign.center),
                        ),
                      ),
                    const SizedBox(height: Space.s16),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
