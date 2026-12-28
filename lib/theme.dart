import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Global theme switch (Settings > Dark mode).
class AppTheme {
  static final ValueNotifier<bool> dark = ValueNotifier<bool>(false);

  static ThemeData get data {
    final d = dark.value;
    final b = d ? Brightness.dark : Brightness.light;
    return ThemeData(
      useMaterial3: true,
      brightness: b,
      scaffoldBackgroundColor: C.bg,
      colorScheme: ColorScheme.fromSeed(seedColor: C.primary, brightness: b),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData(brightness: b).textTheme),
    );
  }

  /// Rebuilds every mounted widget so colours that depend on dark mode refresh.
  static void rebuildAll() {
    void r(Element e) {
      e.markNeedsBuild();
      e.visitChildren(r);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(r);
  }
}

bool get _d => AppTheme.dark.value;

class C {
  static const primary = Color(0xFF1558CC);
  static const primaryLight = Color(0xFF2F7BEF);
  static const navy = Color(0xFF0B1F4B);
  static const green = Color(0xFF16A34A);
  static const teal = Color(0xFF0D9488);
  static const orange = Color(0xFFEA7C0C);
  static const purple = Color(0xFF7C3AED);
  static const pink = Color(0xFFDB2777);
  static const red = Color(0xFFDC2626);

  static Color get bg => _d ? const Color(0xFF0E1526) : const Color(0xFFEEF3FF);
  static Color get card => _d ? const Color(0xFF18223A) : Colors.white;
  static Color get text => _d ? const Color(0xFFE8EEFF) : navy;
  static Color get sub => _d ? const Color(0xFF9AA8C7) : const Color(0xFF6B7A99);
  static Color get border => _d ? const Color(0xFF263253) : const Color(0xFFE3EAF7);
  static Color get tint => _d ? const Color(0xFF22305A) : const Color(0xFFE6EEFD);
  static Color get link => _d ? const Color(0xFF6CA2FF) : primary;
  static Color tintOf(Color c) => c.withOpacity(_d ? .22 : .13);
}

TextStyle ts(double size,
        {FontWeight w = FontWeight.w400, Color? color, double? height, double? spacing}) =>
    GoogleFonts.poppins(
        fontSize: size,
        fontWeight: w,
        color: color ?? C.text,
        height: height,
        letterSpacing: spacing);
