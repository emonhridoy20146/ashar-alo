import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/providers.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/status_colors.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/common.dart';
import '../../../../core/ui/refreshable.dart';
import '../../../../l10n/app_localizations.dart';
import '../collection_providers.dart';
import '../domain/collection_rules.dart';
import '../domain/receipt_pdf.dart';
import 'method_visuals.dart';

/// Success screen (design guide §4.3): the receipt itself is the screen. Internal flags are never shown here —
/// the customer may be watching.
class CollectSuccessScreen extends ConsumerStatefulWidget {
  const CollectSuccessScreen({super.key, required this.clientId});
  final String clientId;
  @override
  ConsumerState<CollectSuccessScreen> createState() => _CollectSuccessScreenState();
}

class _CollectSuccessScreenState extends ConsumerState<CollectSuccessScreen> {
  final _receiptKey = GlobalKey();

  Future<void> _share(CollectionRow c) => shareReceiptImage(_receiptKey, c.receiptNo);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final row = ref.watch(collectionProvider(widget.clientId)).value;
    if (row == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final synced = row.syncState == 'synced';

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(Space.screen, Space.s24, Space.screen, Space.s16),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _SuccessMark(),
                      const SizedBox(width: Space.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(header: true, child: Text(l.collectSuccessTitle, style: t.headlineSmall)),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: Space.s4),
                                  child: Icon(synced ? AloIcons.cloud_done_rounded : AloIcons.smartphone_rounded, size: 18, color: cs.onSurfaceVariant),
                                ),
                                const SizedBox(width: Space.s4),
                                Flexible(child: Text(synced ? l.reachedServer : l.savedOnPhone, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.s20),
                  RepaintBoundary(key: _receiptKey, child: ReceiptCard(row: row)),
                  if (row.receiptNo.contains('-OFF')) ...[
                    const SizedBox(height: Space.s12),
                    InfoBanner(icon: AloIcons.info_outline_rounded, text: l.collectOfflineReceipt),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s16),
              child: Column(
                children: [
                  Row(children: [
                    Expanded(child: OutlinedButton.icon(onPressed: () => _share(row), icon: const Icon(AloIcons.share_rounded), label: _OneLine(l.actionShareReceipt))),
                    const SizedBox(width: Space.s8),
                    IconButton.outlined(
                      key: const Key('receipt-pdf'),
                      tooltip: l.actionReceiptPdf,
                      onPressed: () => shareReceiptPdf(_receiptKey, row.receiptNo),
                      icon: const Icon(AloIcons.picture_as_pdf_rounded),
                    ),
                  ]),
                  const SizedBox(height: Space.s8),
                  Row(children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => context.pushReplacement('/customers/${row.customerId}?action=promise'),
                        icon: const Icon(AloIcons.handshake_rounded),
                        label: _OneLine(l.actionNewPromise),
                      ),
                    ),
                    const SizedBox(width: Space.s8),
                    Expanded(child: FilledButton(onPressed: () => context.pop(), child: _OneLine(l.actionDone))),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The success mark: a pine check that arrives once ([Motion.slow], [Motion.emphasized]); drawn at once when
/// animations are off. No confetti, nothing loops.
class _SuccessMark extends StatelessWidget {
  const _SuccessMark();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: reduce ? 1 : 0, end: 1),
        duration: reduce ? Duration.zero : Motion.slow,
        curve: Motion.emphasized,
        builder: (context, v, child) => Opacity(opacity: v.clamp(0.0, 1.0), child: Transform.scale(scale: 0.6 + 0.4 * v, child: child)),
        child: Container(
          width: Sizes.minTarget,
          height: Sizes.minTarget,
          decoration: BoxDecoration(color: cs.primary, shape: BoxShape.circle),
          child: Icon(AloIcons.check_rounded, size: 28, color: cs.onPrimary),
        ),
      ),
    );
  }
}

/// A button label that stays on one line: it shrinks before it wraps or overflows (360 dp, text scale 1.3).
class _OneLine extends StatelessWidget {
  const _OneLine(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1, softWrap: false));
}

/// Shares the receipt drawn under [key] as a 1080-px-wide PNG named after the
/// receipt. The phone's share sheet sends it, saves it or prints it.
Future<void> shareReceiptImage(GlobalKey key, String receiptNo) async {
  final boundary = key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
  if (boundary == null) return;
  final ratio = 1080 / boundary.size.width;
  final image = await boundary.toImage(pixelRatio: ratio);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  if (bytes == null) return;
  await SharePlus.instance.share(
    ShareParams(files: [XFile.fromData(bytes.buffer.asUint8List(), mimeType: 'image/png', name: '$receiptNo.png')]),
  );
}

/// Shares the receipt drawn under [key] as a one-page PDF (FR-M-055); the
/// share sheet prints it, saves it or sends it.
Future<void> shareReceiptPdf(GlobalKey key, String receiptNo) async {
  final boundary = key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
  if (boundary == null) return;
  final image = await boundary.toImage(pixelRatio: 1080 / boundary.size.width);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  if (bytes == null) return;
  final pdf = await receiptPdfBytes(png: bytes.buffer.asUint8List(), widthPx: image.width, heightPx: image.height, receiptNo: receiptNo);
  await SharePlus.instance.share(ShareParams(files: [XFile.fromData(pdf, mimeType: 'application/pdf', name: '$receiptNo.pdf')]));
}

/// The receipt of any collection on this phone, at any later time (FR-M-050):
/// opened from Today's Work and from the customer's timeline. The same card
/// the customer saw; share sends, saves or prints it. Works offline.
class ReceiptScreen extends ConsumerStatefulWidget {
  const ReceiptScreen({super.key, required this.clientId});
  final String clientId;
  @override
  ConsumerState<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  final _receiptKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final q = ref.watch(collectionProvider(widget.clientId));
    final row = q.value;
    return Scaffold(
      appBar: AppBar(title: Text(l.receiptTitle)),
      body: row == null
          ? (q.isLoading ? const Center(child: CircularProgressIndicator()) : EmptyState(icon: AloIcons.receipt_long_outlined, title: l.receiptNotOnPhone, body: ''))
          : SafeArea(
              child: Column(children: [
                Expanded(
                  // Pull down: a sync brings the ERP posting state of this receipt.
                  child: PullToRefresh(
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s16),
                      children: [
                        RepaintBoundary(key: _receiptKey, child: ReceiptCard(row: row)),
                        if (row.receiptNo.contains('-OFF')) ...[
                          const SizedBox(height: Space.s12),
                          InfoBanner(icon: AloIcons.info_outline_rounded, text: l.collectOfflineReceipt),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s16),
                  child: Column(children: [
                    Row(children: [
                      Expanded(
                        child: FilledButton.icon(onPressed: () => shareReceiptImage(_receiptKey, row.receiptNo), icon: const Icon(AloIcons.share_rounded), label: _OneLine(l.actionShareReceipt)),
                      ),
                      const SizedBox(width: Space.s8),
                      IconButton.outlined(
                        key: const Key('receipt-pdf'),
                        tooltip: l.actionReceiptPdf,
                        onPressed: () => shareReceiptPdf(_receiptKey, row.receiptNo),
                        icon: const Icon(AloIcons.picture_as_pdf_rounded),
                      ),
                    ]),
                    const SizedBox(height: Space.s8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(onPressed: () => context.push('/customers/${row.customerId}'), icon: const Icon(AloIcons.person_rounded), label: _OneLine(l.receiptOpenCustomer)),
                    ),
                  ]),
                ),
              ]),
            ),
    );
  }
}

/// The field receipt (shared as a 1080-px-wide PNG; design guide §5): a paper slip torn from the roll — a
/// perforated top edge, the society's full name, the receipt number in mono, the amount in figures and words,
/// label / value rows on hairlines, and the honest state line while field-api has not answered yet.
///
/// A receipt is paper: it is drawn light in the dark theme too (it is what the member sees and what is shared).
class ReceiptCard extends ConsumerWidget {
  const ReceiptCard({super.key, required this.row});
  final CollectionRow row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final outer = Theme.of(context);
    return Theme(
      data: outer.brightness == Brightness.light ? outer : AppTheme.light(),
      child: Builder(builder: (context) => _slip(context, ref)),
    );
  }

  Widget _slip(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final settings = ref.watch(serverSettingsProvider);
    final method = PaymentMethodX.fromWire(row.method);
    // Official only once the server answered applied/replayed (CLAUDE.md §2.5): received, verified, applied after a conflict.
    final posted = const {'received', 'verified', 'resolved_applied', 'posted', 'resolved_posted'}.contains(row.status);
    final user = ref.watch(_collectorProvider);
    final pending = context.statusColors.of(AppStatus.pending);
    final ink2 = cs.onSurfaceVariant;
    return CustomPaint(
      foregroundPainter: _SlipEdgePainter(color: cs.outlineVariant),
      child: ClipPath(
        clipper: const _SlipClipper(),
        child: ColoredBox(
          color: cs.surface,
          child: DefaultTextStyle.merge(
            style: TextStyle(color: cs.onSurface),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Space.s20, _slipTooth + Space.s20, Space.s20, Space.s20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // The society's full legal name is the letterhead (no logo block, no coloured band).
                  Text(l.receiptOrgName, style: t.titleSmall!.copyWith(color: cs.primary), textAlign: TextAlign.center),
                  const SizedBox(height: Space.s2),
                  Text(l.receiptTitle, style: t.labelMedium!.copyWith(color: ink2), textAlign: TextAlign.center),
                  const SizedBox(height: Space.s12),
                  SizedBox(height: 1.5, child: CustomPaint(painter: _DottedRulePainter(color: cs.outline))),
                  const SizedBox(height: Space.s12),
                  Text(l.collectReviewReceipt, style: t.bodySmall!.copyWith(color: ink2)),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(row.receiptNo, maxLines: 1, style: AppTheme.mono(t.titleSmall!).copyWith(letterSpacing: 0.5)),
                  ),
                  Text(f.dateTime(row.recordedAt), style: t.bodySmall!.copyWith(color: ink2)),
                  const SizedBox(height: Space.s16),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(f.money(row.amountPoisha), maxLines: 1, style: AppTheme.tabular(t.displayMedium!)),
                  ),
                  Text(f.words(row.amountPoisha), style: t.bodyMedium!.copyWith(color: cs.primary, fontWeight: FontWeight.w600)),
                  const SizedBox(height: Space.s12),
                  Container(height: 1.5, color: cs.onSurface),
                  _line(context, l.collectReviewCustomer, '${row.customerName} · ${row.customerCode}'),
                  _line(context, l.collectReviewMethod, row.transactionRef == null ? methodLabel(l, method) : '${methodLabel(l, method)} · ${row.transactionRef}'),
                  if (user != null) _line(context, l.receiptCollector, user),
                  if (!posted)
                    Container(
                      margin: const EdgeInsets.only(top: Space.s12),
                      padding: const EdgeInsets.symmetric(horizontal: Space.s12, vertical: Space.s8),
                      decoration: BoxDecoration(color: pending.bg, borderRadius: Radii.brSm),
                      child: Row(children: [
                        Icon(AloIcons.schedule_rounded, size: 16, color: pending.fg),
                        const SizedBox(width: Space.s8),
                        Expanded(child: Text(l.receiptPendingErp, style: t.bodySmall!.copyWith(color: pending.fg, fontWeight: FontWeight.w600))),
                      ]),
                    ),
                  if (settings['hotline'] != null) ...[
                    const SizedBox(height: Space.s16),
                    Text('${l.receiptHotline}: ${settings['hotline']}', style: t.bodySmall!.copyWith(color: ink2), textAlign: TextAlign.center),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Label left, value right, a hairline under it.
  Widget _line(BuildContext context, String k, String v) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: cs.outlineVariant))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.s8),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ConstrainedBox(constraints: const BoxConstraints(maxWidth: 104), child: Text(k, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
          const SizedBox(width: Space.s12),
          Expanded(child: Text(v, style: t.bodyMedium!.copyWith(fontWeight: FontWeight.w600), textAlign: TextAlign.end)),
        ]),
      ),
    );
  }
}

/// Depth of the perforation teeth on the slip's top edge.
const _slipTooth = 7.0;

/// The outline of the slip: a zig-zag torn edge on top, soft corners at the bottom.
Path _slipPath(Size size) {
  final teeth = (size.width / 14).round().clamp(4, 400);
  final w = size.width / teeth;
  const r = Radii.sm;
  final p = Path()..moveTo(0, _slipTooth);
  for (var i = 0; i < teeth; i++) {
    p
      ..lineTo(w * i + w / 2, 0)
      ..lineTo(w * (i + 1), _slipTooth);
  }
  p
    ..lineTo(size.width, size.height - r)
    ..arcToPoint(Offset(size.width - r, size.height), radius: const Radius.circular(r))
    ..lineTo(r, size.height)
    ..arcToPoint(Offset(0, size.height - r), radius: const Radius.circular(r))
    ..close();
  return p;
}

class _SlipClipper extends CustomClipper<Path> {
  const _SlipClipper();

  @override
  Path getClip(Size size) => _slipPath(size);

  @override
  bool shouldReclip(_SlipClipper oldClipper) => false;
}

/// The hairline around the slip (a sheet needs its edge in sunlight, design guide §2.3).
class _SlipEdgePainter extends CustomPainter {
  _SlipEdgePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawPath(
        _slipPath(size),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..strokeJoin = StrokeJoin.round
          ..color = color,
      );

  @override
  bool shouldRepaint(_SlipEdgePainter old) => old.color != color;
}

/// A dotted rule across the slip, under the letterhead.
class _DottedRulePainter extends CustomPainter {
  _DottedRulePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (var x = 0.75; x < size.width; x += 6) {
      canvas.drawLine(Offset(x, size.height / 2), Offset(x + 1.5, size.height / 2), p);
    }
  }

  @override
  bool shouldRepaint(_DottedRulePainter old) => old.color != color;
}

/// Collector "name · code" from the cached session user.
final _collectorProvider = FutureProvider<String?>((ref) async {
  final raw = await ref.watch(secureStoreProvider).read('session_user');
  if (raw == null) return null;
  final j = jsonDecode(raw) as Map<String, dynamic>;
  final name = (j['name'] as Map<String, dynamic>?)?['bn'] as String? ?? '';
  return '$name · ${j['employeeCode'] ?? ''}';
}).select((v) => v.value);
