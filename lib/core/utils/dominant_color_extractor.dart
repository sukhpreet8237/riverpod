import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

// =============================================================================
// IMAGE COLOR EXTRACTION WITH CACHING
// =============================================================================
class DominantColorExtractor {
  static final Map<String, Color> _cache = {};

  static Future<Color> getColor(String imageUrl,
      {Color fallback = const Color(0xFFEBE8E3)}) async {
    // Return cached color if available
    if (_cache.containsKey(imageUrl)) {
      return _cache[imageUrl]!;
    }

    try {
      final palette =
          await PaletteGenerator.fromImageProvider(NetworkImage(imageUrl));
      final color = palette.vibrantColor?.color ??
          palette.lightVibrantColor?.color ??
          palette.darkVibrantColor?.color ??
          palette.dominantColor?.color ??
          fallback;
      _cache[imageUrl] = color; // Cache the result
      return color;
    } catch (_) {
      _cache[imageUrl] = fallback;
      return fallback;
    }
  }
}
