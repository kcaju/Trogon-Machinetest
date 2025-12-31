import 'package:flutter/material.dart';

class ColorPalette {
  ColorPalette._(); // prevents instantiation

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;

  static const Color primaryBlue =
      Color(0xFF090B5E); // from #090B5E4D (without opacity)
  static const Color green = Color(0xFF25B38D);
  static const Color yellow = Color(0xFFFDB918);
  static const Color cyan = Color(0xFF00ABBC);
  static const Color indicatorColor = Color(0xFFEBEBEB);
  static const Color dotsGreen = Color(0xFF508066);
  static const Color textGrey = Color(0xFF2F2F2F);
  static const Color yellowtext = Color(0xFFF2B93B);

  //gradient use
  static const Color blue1 = Color(0xFF2E5F87);
  static const Color blue2 = Color(0xFF2F49C8);

  // If you want the exact #090B5E4D with opacity:
  static const Color primaryBlueWithOpacity = Color(0x4D090B5E);
}
