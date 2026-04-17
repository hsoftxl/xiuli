import 'package:flutter/material.dart';

class ThemeConfig {
  final List<Color> blockGradient;
  final Color baseColor;
  final Color movingBlockColor;
  final List<Color> backgroundGradient;

  ThemeConfig({
    required this.blockGradient,
    required this.baseColor,
    required this.movingBlockColor,
    required this.backgroundGradient,
  });
}

class Themes {
  static final Map<String, ThemeConfig> all = {
    'candy': ThemeConfig(
      blockGradient: [
        const Color(0xFFFF6B6B),
        const Color(0xFFFFA502),
        const Color(0xFFFFFA65),
        const Color(0xFF7BED9F),
        const Color(0xFF70A1FF),
        const Color(0xFF5352ED),
        const Color(0xFFA55EEA),
      ],
      baseColor: const Color(0xFF5352ED),
      movingBlockColor: const Color.fromARGB(204, 255, 107, 157),
      backgroundGradient: [
        const Color(0xFF1A0A2E),
        const Color(0xFF16213E),
        const Color(0xFF0F0F23),
      ],
    ),
    'ocean': ThemeConfig(
      blockGradient: [
        const Color(0xFF00D2D3),
        const Color(0xFF00B894),
        const Color(0xFF0984E3),
        const Color(0xFF6C5CE7),
        const Color(0xFFA29BFE),
        const Color(0xFF74B9FF),
        const Color(0xFF81ECEC),
      ],
      baseColor: const Color(0xFF0984E3),
      movingBlockColor: const Color.fromARGB(204, 0, 210, 211),
      backgroundGradient: [
        const Color(0xFF0C2461),
        const Color(0xFF0F3460),
        const Color(0xFF1A1A2E),
      ],
    ),
    'sunset': ThemeConfig(
      blockGradient: [
        const Color(0xFFFF4757),
        const Color(0xFFFF6B6B),
        const Color(0xFFFFA502),
        const Color(0xFFFF8C42),
        const Color(0xFFFEA47F),
        const Color(0xFFF97F51),
        const Color(0xFFFD79A8),
      ],
      baseColor: const Color(0xFFFF6B6B),
      movingBlockColor: const Color.fromARGB(204, 255, 140, 66),
      backgroundGradient: [
        const Color(0xFF1D1B1A),
        const Color(0xFF2C2C34),
        const Color(0xFF1F1D1E),
      ],
    ),
  };

  static ThemeConfig getTheme(String themeName) {
    return all[themeName] ?? all['candy']!;
  }
}
