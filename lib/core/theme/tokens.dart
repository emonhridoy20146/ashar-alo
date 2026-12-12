import 'dart:ui' show Brightness;

import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';

/// Alo tokens v2.0 — the "খাতা ও আলো" design system (design guide §2, ADR-MF-020).
///
/// These are Ashar Alo's own tokens: warm paper, pine ink, one marigold accent. They are no longer kept equal to
/// admin-web or the Howlader staff-app. Canonical values: `docs/design-tokens.json`; the token test
/// (`test/core/theme/tokens_test.dart`) compares this file with the JSON and checks contrast.
abstract final class Brand {
  static const c50 = Color(0xFFEEF7F2);
  static const c100 = Color(0xFFDCEFE6);
  static const c200 = Color(0xFFB5DDCB);
  static const c300 = Color(0xFF84C5AB);
  static const c400 = Color(0xFF4FA688);
  static const c500 = Color(0xFF26856A);

  /// Pine: the primary ink (7.5 : 1 on paper).
  static const c600 = Color(0xFF0F5B48);
  static const c700 = Color(0xFF0C4A3B);
  static const c800 = Color(0xFF0A3A2E);
  static const c900 = Color(0xFF082C23);
  static const c950 = Color(0xFF041A14);
}

/// Marigold "প্রদীপ": the one accent. Only the collect action, the sunrise and the brand mark use it; never a
/// status, never text on paper.
abstract final class Lamp {
  static const ink = Color(0xFF2A1A00);
  static const light = Color(0xFFF2A20C);
  static const dark = Color(0xFFFFC04A);
  static const tintLight = Color(0xFFFCEFCF);
  static const tintDark = Color(0xFF3A2A08);

  static Color of(Brightness b) => b == Brightness.dark ? dark : light;
  static Color tintOf(Brightness b) => b == Brightness.dark ? tintDark : tintLight;
}

/// Paper: the warm neutral ramp. 50 is the page, 0 a sheet on it, 200 the ruled line, 900 the ink.
abstract final class Neutral {
  static const c0 = Color(0xFFFFFDF8);
  static const c25 = Color(0xFFFDFAF3);
  static const c50 = Color(0xFFFBF7EF);
  static const c100 = Color(0xFFF3EDE0);
  static const c200 = Color(0xFFE6DDCB);
  static const c300 = Color(0xFFCFC4AD);
  static const c400 = Color(0xFF9A8D74);
  static const c500 = Color(0xFF7A6F5C);
  static const c600 = Color(0xFF655B4A);
  static const c700 = Color(0xFF4A4337);
  static const c800 = Color(0xFF332E25);
  static const c900 = Color(0xFF1F1B14);
  static const c950 = Color(0xFF12100B);
}

/// Night: dark-mode surfaces (`color.dark`). Warm charcoal, never blue-black.
abstract final class DarkTokens {
  static const background = Color(0xFF12140F);
  static const surface = Color(0xFF1A1D16);
  static const raised = Color(0xFF23271E);
  static const border = Color(0xFF34392D);
  static const frame = Color(0xFF6F6A5A);
  static const text = Color(0xFFEFEADD);
  static const textSecondary = Color(0xFFB9B29F);
  static const primary = Color(0xFF7FD1B0);
}

/// Payment method accent colours (`color.paymentMethod`). Glyphs only — no third-party logos.
abstract final class MethodColors {
  static const cash = Color(0xFF0F5B48);
  static const bkash = Color(0xFFC2185B);
  static const nagad = Color(0xFFD8590B);
  static const rocket = Color(0xFF6A3FA0);
  static const bankTransfer = Color(0xFF0B5F73);
  static const otherMobile = Color(0xFF655B4A);
}

/// 4-pt spacing scale.
abstract final class Space {
  static const s0 = 0.0;
  static const s2 = 2.0;
  static const s4 = 4.0;
  static const s8 = 8.0;
  static const s12 = 12.0;
  static const s16 = 16.0;
  static const s20 = 20.0;
  static const s24 = 24.0;
  static const s32 = 32.0;
  static const s40 = 40.0;
  static const s48 = 48.0;
  static const s64 = 64.0;

  /// Screen side margin.
  static const screen = s20;

  /// Gap between sheets.
  static const cardGap = s12;
}

abstract final class Radii {
  static const xs = 6.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 22.0;
  static const xxl = 30.0;
  static const full = 9999.0;

  static const brXs = BorderRadius.all(Radius.circular(xs));
  static const brSm = BorderRadius.all(Radius.circular(sm));
  static const brMd = BorderRadius.all(Radius.circular(md));
  static const brLg = BorderRadius.all(Radius.circular(lg));
  static const brXl = BorderRadius.all(Radius.circular(xl));
  static const brXxl = BorderRadius.all(Radius.circular(xxl));
}

/// Elevation (`shadow.*`): exactly two shadows, both warm ink `rgb(31 27 20)`. Sheets have none. Light theme only —
/// in dark mode depth comes from the raised surface and its 1 px border, so [of] returns no shadow there.
abstract final class Shadows {
  /// The floating dock and the collect button.
  static const dock = [
    BoxShadow(color: Color(0x471F1B14), offset: Offset(0, 10), blurRadius: 28, spreadRadius: -6),
    BoxShadow(color: Color(0x1A1F1B14), offset: Offset(0, 2), blurRadius: 6),
  ];

  /// Bottom sheets and menus.
  static const lift = [
    BoxShadow(color: Color(0x2E1F1B14), offset: Offset(0, -6), blurRadius: 24, spreadRadius: -8),
  ];

  /// Kept names of the v1 scale: a sheet resting on paper has no shadow; [md] is the dock shadow.
  static const sm = none;
  static const md = dock;
  static const none = <BoxShadow>[];

  /// The shadow for [brightness]: [level] in light mode, none in dark mode.
  static List<BoxShadow> of(Brightness brightness, List<BoxShadow> level) => brightness == Brightness.dark ? none : level;
}

abstract final class Motion {
  static const fast = Duration(milliseconds: 140);
  static const base = Duration(milliseconds: 240);
  static const slow = Duration(milliseconds: 420);

  /// easeOutCubic: things arrive.
  static const standard = Cubic(0.33, 1, 0.68, 1);

  /// easeOutQuint: the sunrise and the success mark.
  static const emphasized = Cubic(0.22, 1, 0.36, 1);
}

abstract final class Sizes {
  /// Minimum touch target (dp).
  static const minTarget = 48.0;

  /// Primary flow buttons and extended FAB height.
  static const primaryButton = 56.0;

  /// Two-line list row.
  static const row2 = 68.0;

  /// Three-line list row with badges (customer tile).
  static const row3 = 88.0;

  /// Keypad key height.
  static const keypadKey = 72.0;

  /// Camera shutter.
  static const shutter = 72.0;

  /// Floating dock height and its collect button.
  static const dock = 68.0;
  static const dockAction = 64.0;
}
