import 'package:material_ui/material_ui.dart';

import 'status_colors.dart';
import 'tag_colors.dart';
import 'tokens.dart';

/// The "খাতা ও আলো" theme (design guide §2): warm paper, pine ink, pill buttons, flat sheets with ruled lines.
/// Material 3 widgets are used as plumbing only; every role and shape is set here so nothing shows a default.
abstract final class AppTheme {
  /// Text: Hind Siliguri (Bangla + Latin).
  static const fontFamily = 'HindSiliguri';

  /// Display: Anek Bangla (Bangla + Latin) — titles and amounts.
  static const displayFamily = 'AnekBangla';
  static const fontFallback = ['HindSiliguri'];
  static const monoFamily = 'JetBrainsMono';

  static ThemeData light({bool highContrast = false}) => _build(_lightScheme(highContrast), Brightness.light, highContrast);

  static ThemeData dark({bool highContrast = false}) => _build(_darkScheme, Brightness.dark, highContrast);

  static ColorScheme _lightScheme(bool hc) => ColorScheme(
        brightness: Brightness.light,
        primary: Brand.c600,
        onPrimary: Neutral.c0,
        primaryContainer: Brand.c100,
        onPrimaryContainer: Brand.c800,
        secondary: Neutral.c700,
        onSecondary: Neutral.c0,
        secondaryContainer: Neutral.c100,
        onSecondaryContainer: Neutral.c900,
        tertiary: Lamp.light,
        onTertiary: Lamp.ink,
        tertiaryContainer: Lamp.tintLight,
        onTertiaryContainer: const Color(0xFF5A3A00),
        error: const Color(0xFFB3261E),
        onError: Neutral.c0,
        errorContainer: const Color(0xFFFBE9E5),
        onErrorContainer: const Color(0xFF7A1712),
        surface: Neutral.c0,
        onSurface: Neutral.c900,
        surfaceContainerLowest: Neutral.c0,
        surfaceContainerLow: Neutral.c25,
        surfaceContainer: Neutral.c50,
        surfaceContainerHigh: Neutral.c100,
        surfaceContainerHighest: Neutral.c200,
        onSurfaceVariant: hc ? Neutral.c800 : Neutral.c600,
        outline: hc ? Neutral.c600 : Neutral.c400,
        outlineVariant: hc ? Neutral.c400 : Neutral.c200,
        inverseSurface: Neutral.c900,
        onInverseSurface: Neutral.c50,
        inversePrimary: Brand.c300,
        surfaceTint: Colors.transparent,
        shadow: Neutral.c900,
        scrim: Neutral.c950,
      );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: DarkTokens.primary,
    onPrimary: Color(0xFF06261D),
    primaryContainer: Color(0xFF143B30),
    onPrimaryContainer: Brand.c100,
    secondary: Neutral.c300,
    onSecondary: Neutral.c900,
    secondaryContainer: Color(0xFF2B2F25),
    onSecondaryContainer: DarkTokens.text,
    tertiary: Lamp.dark,
    onTertiary: Lamp.ink,
    tertiaryContainer: Lamp.tintDark,
    onTertiaryContainer: Color(0xFFFFE2A6),
    error: Color(0xFFFF8A7A),
    onError: Color(0xFF3A1612),
    errorContainer: Color(0xFF3A1612),
    onErrorContainer: Color(0xFFFFD2CA),
    surface: DarkTokens.surface,
    onSurface: DarkTokens.text,
    surfaceContainerLowest: DarkTokens.background,
    surfaceContainerLow: Color(0xFF171A13),
    surfaceContainer: DarkTokens.raised,
    surfaceContainerHigh: Color(0xFF2B2F25),
    surfaceContainerHighest: Color(0xFF34392D),
    onSurfaceVariant: DarkTokens.textSecondary,
    outline: DarkTokens.frame,
    outlineVariant: DarkTokens.border,
    inverseSurface: DarkTokens.text,
    onInverseSurface: Neutral.c900,
    inversePrimary: Brand.c600,
    surfaceTint: Colors.transparent,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static TextTheme _textTheme(Color on) {
    TextStyle s(String family, double size, double line, FontWeight w) => TextStyle(
          fontFamily: family,
          fontFamilyFallback: fontFallback,
          fontSize: size,
          height: line / size,
          fontWeight: w,
          color: on,
          letterSpacing: 0,
          leadingDistribution: TextLeadingDistribution.even,
        );
    const d = displayFamily, b = fontFamily;
    const bold = FontWeight.w700, sb = FontWeight.w600, r = FontWeight.w400;
    return TextTheme(
      displayLarge: s(d, 48, 58, bold),
      displayMedium: s(d, 40, 48, bold),
      displaySmall: s(d, 34, 42, bold),
      headlineLarge: s(d, 32, 40, bold),
      headlineMedium: s(d, 28, 36, bold),
      headlineSmall: s(d, 24, 32, bold),
      titleLarge: s(d, 22, 30, sb),
      titleMedium: s(d, 18, 26, sb),
      titleSmall: s(d, 16, 24, sb),
      bodyLarge: s(b, 17, 28, r),
      bodyMedium: s(b, 16, 26, r),
      bodySmall: s(b, 14, 22, r),
      labelLarge: s(b, 16, 24, sb),
      labelMedium: s(b, 14, 20, sb),
      labelSmall: s(b, 12, 16, sb),
    );
  }

  static ThemeData _build(ColorScheme cs, Brightness b, bool hc) {
    final text = _textTheme(cs.onSurface);
    final isDark = b == Brightness.dark;
    final borderW = hc ? 1.5 : 1.0;
    final status = isDark ? StatusColors.dark : (hc ? StatusColors.light.highContrast() : StatusColors.light);
    final semantic = isDark ? SemanticColors.dark : SemanticColors.light;
    final tags = isDark ? TagColors.dark : (hc ? TagColors.light.highContrast() : TagColors.light);
    final actions = isDark ? ActionColors.dark : ActionColors.light;
    final paper = isDark ? DarkTokens.background : Neutral.c50;
    final field = isDark ? DarkTokens.raised : Neutral.c100;
    const pill = StadiumBorder();
    const btnSize = Size(Sizes.minTarget, Sizes.primaryButton);

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: cs,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFallback,
      textTheme: text,
      scaffoldBackgroundColor: paper,
      canvasColor: paper,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: [status, semantic, tags, actions],
      // A flat ink wash instead of the Material sparkle.
      splashFactory: InkRipple.splashFactory,
      splashColor: cs.primary.withValues(alpha: 0.08),
      highlightColor: cs.primary.withValues(alpha: 0.05),
      appBarTheme: AppBarTheme(
        backgroundColor: paper,
        foregroundColor: cs.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: Space.s4,
        titleTextStyle: text.titleLarge,
        toolbarHeight: 60,
      ),
      // A sheet: flat paper with a hairline edge; no shadow.
      cardTheme: CardThemeData(
        color: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: Radii.brXl,
          side: BorderSide(color: cs.outlineVariant, width: borderW),
        ),
      ),
      dividerTheme: DividerThemeData(color: cs.outlineVariant, thickness: borderW, space: borderW),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: btnSize,
          shape: pill,
          elevation: 0,
          textStyle: text.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: Space.s24),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: btnSize,
          shape: pill,
          elevation: 0,
          backgroundColor: field,
          foregroundColor: cs.onSurface,
          textStyle: text.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: Space.s24),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: btnSize,
          shape: pill,
          foregroundColor: cs.onSurface,
          textStyle: text.labelLarge,
          side: BorderSide(color: cs.outline, width: borderW),
          padding: const EdgeInsets.symmetric(horizontal: Space.s20),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(Sizes.minTarget, Sizes.minTarget),
          shape: pill,
          textStyle: text.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
      ),
      // The marigold action. Screens that still use a FAB get the lamp, not the pine.
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cs.tertiary,
        foregroundColor: cs.onTertiary,
        extendedTextStyle: text.labelLarge,
        extendedSizeConstraints: const BoxConstraints(minHeight: Sizes.primaryButton, minWidth: 120),
        shape: pill,
        elevation: isDark ? 0 : 4,
        highlightElevation: isDark ? 0 : 6,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: cs.primaryContainer,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelSmall!.copyWith(color: s.contains(WidgetState.selected) ? cs.primary : cs.onSurfaceVariant),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(size: 24, color: s.contains(WidgetState.selected) ? cs.primary : cs.onSurfaceVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        labelStyle: text.labelMedium,
        shape: const StadiumBorder(),
        side: BorderSide(color: cs.outlineVariant, width: borderW),
        padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s8),
        backgroundColor: cs.surface,
        selectedColor: cs.primary,
        secondaryLabelStyle: text.labelMedium!.copyWith(color: cs.onPrimary),
        checkmarkColor: cs.onPrimary,
        showCheckmark: false,
      ),
      // Filled field on paper, label above (screens pass the label as a Text over the field or as labelText).
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: field,
        contentPadding: const EdgeInsets.symmetric(horizontal: Space.s16, vertical: Space.s16),
        border: OutlineInputBorder(borderRadius: Radii.brMd, borderSide: hc ? BorderSide(color: cs.outline, width: borderW) : BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: Radii.brMd, borderSide: hc ? BorderSide(color: cs.outline, width: borderW) : BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: Radii.brMd, borderSide: BorderSide(color: cs.primary, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: Radii.brMd, borderSide: BorderSide(color: cs.error, width: borderW)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: Radii.brMd, borderSide: BorderSide(color: cs.error, width: 2)),
        labelStyle: text.bodyLarge!.copyWith(color: cs.onSurfaceVariant),
        floatingLabelStyle: text.labelLarge!.copyWith(color: cs.primary),
        hintStyle: text.bodyLarge!.copyWith(color: cs.onSurfaceVariant),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: cs.outlineVariant,
        dragHandleSize: const Size(44, 5),
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.xxl))),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: Radii.brXxl),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium!.copyWith(color: cs.onSurfaceVariant),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: isDark ? 0 : 6,
        shape: RoundedRectangleBorder(borderRadius: Radii.brLg, side: BorderSide(color: cs.outlineVariant)),
        textStyle: text.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: cs.inverseSurface,
        shape: const StadiumBorder(),
        elevation: 0,
        contentTextStyle: text.bodyMedium!.copyWith(color: cs.onInverseSurface),
      ),
      listTileTheme: ListTileThemeData(
        minVerticalPadding: Space.s12,
        contentPadding: const EdgeInsets.symmetric(horizontal: Space.s20),
        titleTextStyle: text.bodyLarge!.copyWith(fontWeight: FontWeight.w600),
        subtitleTextStyle: text.bodySmall!.copyWith(color: cs.onSurfaceVariant),
        iconColor: cs.onSurfaceVariant,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          minimumSize: const Size(Sizes.minTarget, Sizes.minTarget),
          textStyle: text.labelLarge,
          shape: pill,
          backgroundColor: field,
          selectedBackgroundColor: cs.primary,
          selectedForegroundColor: cs.onPrimary,
          foregroundColor: cs.onSurface,
          side: BorderSide.none,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? cs.onPrimary : cs.outline),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? cs.primary : field),
        trackOutlineColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? cs.primary : cs.outline),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: cs.primary,
        linearTrackColor: cs.surfaceContainerHigh,
        linearMinHeight: 6,
        borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
      ),
      tabBarTheme: TabBarThemeData(
        labelStyle: text.labelLarge,
        unselectedLabelStyle: text.labelLarge,
        labelColor: cs.primary,
        unselectedLabelColor: cs.onSurfaceVariant,
        indicatorColor: cs.primary,
        dividerColor: cs.outlineVariant,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(builders: {TargetPlatform.android: AloPageTransitionsBuilder()}),
    );
  }

  /// Tabular-figure style for money and times.
  static TextStyle tabular(TextStyle base) =>
      base.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);

  /// Monospace for receipt numbers.
  static TextStyle mono(TextStyle base) =>
      base.copyWith(fontFamily: monoFamily, fontFamilyFallback: fontFallback);
}

/// Pages rise 12 dp and fade in (design guide §2.4) — not the Material zoom. Instant when animations are off.
class AloPageTransitionsBuilder extends PageTransitionsBuilder {
  const AloPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    final a = CurvedAnimation(parent: animation, curve: Motion.standard, reverseCurve: Curves.easeInCubic);
    return FadeTransition(
      opacity: a,
      child: SlideTransition(position: Tween(begin: const Offset(0, 0.03), end: Offset.zero).animate(a), child: child),
    );
  }
}
