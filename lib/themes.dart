import 'package:flutter/material.dart';

class SirahTheme {
  const SirahTheme(this.name, this.bg, this.card, this.primary, this.accent, this.text, this.brightness);
  final String name;
  final Color bg, card, primary, accent, text;
  final Brightness brightness;

  LinearGradient get gradient => LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [card, bg]);

  ThemeData get data {
    final scheme = ColorScheme.fromSeed(seedColor: primary, brightness: brightness)
        .copyWith(primary: primary, onPrimary: bg, secondary: accent, surface: card, onSurface: text);
    final shape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), side: BorderSide(color: primary.withOpacity(.6)));
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      iconTheme: IconThemeData(color: primary),
      appBarTheme: AppBarTheme(backgroundColor: bg, foregroundColor: primary, centerTitle: true),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(shape: shape)),
      listTileTheme: ListTileThemeData(iconColor: primary, selectedColor: accent),
    );
  }
}

const themes = [
  SirahTheme('الملكي الأخضر', Color(0xFF06251C), Color(0xFF0D3A2C), Color(0xFFE3B952), Color(0xFF4CC38A), Color(0xFFF8EFD8), Brightness.dark),
  SirahTheme('الصحراوي الذهبي', Color(0xFFF1DFBB), Color(0xFFFAEDD0), Color(0xFF7A4E14), Color(0xFFA8641C), Color(0xFF3B2708), Brightness.light),
  SirahTheme('الليلي الهادئ', Color(0xFF071333), Color(0xFF10234F), Color(0xFFC9D6EA), Color(0xFF6CC5F5), Color(0xFFEFF4FF), Brightness.dark),
  SirahTheme('الوردي الهادئ', Color(0xFFFBE7F0), Color(0xFFFFF4F9), Color(0xFF8E2F68), Color(0xFF8A5BB5), Color(0xFF3D1630), Brightness.light),
  SirahTheme('الكلاسيكي التراثي', Color(0xFFF4ECDA), Color(0xFFFFF9EC), Color(0xFF6B4A2B), Color(0xFF9A7625), Color(0xFF33261A), Brightness.light),
];
