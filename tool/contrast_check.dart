// ignore_for_file: avoid_print

import 'dart:math' as math;

// Couples de couleurs copiés depuis lib/theme/app_theme.dart.
void main() {
  final couples = <String, (int, int)>{
    'ink / background': (0xFF14201C, 0xFFF6F4EE),
    'ink / surface': (0xFF14201C, 0xFFFFFFFF),
    'ink / accent': (0xFF14201C, 0xFFF2A93B),
    'muted / background': (0xFF55655E, 0xFFF6F4EE),
    'muted / surface': (0xFF55655E, 0xFFFFFFFF),
    'muted / doneBg': (0xFF55655E, 0xFFE3F1EC),
    'primary / surface': (0xFF0F5C4D, 0xFFFFFFFF),
    'onPrimary / primary': (0xFFFFFFFF, 0xFF0F5C4D),
    'onPrimaryMuted / primary': (0xFFD5E6E1, 0xFF0F5C4D),
  };

  for (final entry in couples.entries) {
    final ratio = contrastRatio(entry.value.$1, entry.value.$2);
    final result = ratio >= 4.5 ? 'OK' : 'ECHEC';
    print('${entry.key}: ${ratio.toStringAsFixed(2)}:1 $result');
  }
}

double contrastRatio(int foreground, int background) {
  final lighter = foreground.luminance() > background.luminance()
      ? foreground
      : background;
  final darker = foreground.luminance() > background.luminance()
      ? background
      : foreground;
  return (lighter.luminance() + 0.05) / (darker.luminance() + 0.05);
}

extension on int {
  double luminance() {
    final red = ((this >> 16) & 0xff) / 255;
    final green = ((this >> 8) & 0xff) / 255;
    final blue = (this & 0xff) / 255;

    double channel(double value) {
      return value <= 0.03928
          ? value / 12.92
          : math.pow((value + 0.055) / 1.055, 2.4).toDouble();
    }

    final r = channel(red);
    final g = channel(green);
    final b = channel(blue);
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  }
}
