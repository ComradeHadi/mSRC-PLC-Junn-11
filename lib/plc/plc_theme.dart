import 'package:flutter/material.dart';

/// Shared design tokens for the PLC feature. Colours are derived from the
/// supplied mock-ups (deep navy primary with light-blue accents).
class PlcTheme {
  static const Color primary = Color(0xff1A1C5E);
  static const Color primaryDark = Color(0xff14164B);
  static const Color accentBlue = Color(0xff60A5FA);
  static const Color accentLight = Color(0xff7FC1F8);
  static const Color teal = Color(0xff0F8A99);

  static const Color background = Color(0xffF5F7FB);
  static const Color cardBackground = Color(0xffFFFFFF);
  static const Color cardMuted = Color(0xffEEF1F8);

  static const Color success = Color(0xff10B981);
  static const Color warning = Color(0xffF59E0B);
  static const Color danger = Color(0xffEF4444);

  static const Color textDark = Color(0xff111827);
  static const Color textMuted = Color(0xff6B7280);
  static const Color border = Color(0xffE5E7EB);

  static const TextStyle h1 = TextStyle(
    color: primary,
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  static const TextStyle h2 = TextStyle(
    color: primary,
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle eyebrow = TextStyle(
    color: teal,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.6,
  );

  static const TextStyle body = TextStyle(
    color: textDark,
    fontSize: 14,
    height: 1.4,
  );

  static const TextStyle muted = TextStyle(
    color: textMuted,
    fontSize: 13,
    height: 1.4,
  );

  static const TextStyle label = TextStyle(
    color: textDark,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
  );
}
