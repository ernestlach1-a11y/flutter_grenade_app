import 'package:flutter/material.dart';

class MapVisualTheme {
  final Color primary;
  final Color backgroundTop;
  final Color backgroundBottom;
  final Color accent;

  const MapVisualTheme({
    required this.primary,
    required this.backgroundTop,
    required this.backgroundBottom,
    required this.accent,
  });
}

const dust2Theme = MapVisualTheme(
  primary: Color(0xFFB08968),      // piasek
  backgroundTop: Color(0xFFFFF7ED),
  backgroundBottom: Color(0xFFFFEDD5),
  accent: Color(0xFF92400E),
);

const ancientTheme = MapVisualTheme(
  primary: Color(0xFF3A5A40),      // zieleń
  backgroundTop: Color(0xFFF0FDF4),
  backgroundBottom: Color(0xFFDCFCE7),
  accent: Color(0xFF14532D),
);

const mirageTheme = MapVisualTheme(
  primary: Color(0xFF9F4E4E),        // ciepły czerwono-różowy beton
  backgroundTop: Color(0xFFFFF1F2),  // bardzo jasny róż
  backgroundBottom: Color(0xFFFFE4E6),
  accent: Color(0xFF7F1D1D),         // głęboka czerwień
);

const infernoTheme = MapVisualTheme(
  primary: Color(0xFFB45309),        // ceglasty
  backgroundTop: Color(0xFFFFF7ED),
  backgroundBottom: Color(0xFFFFEDD5),
  accent: Color(0xFF7C2D12),         // ciemna cegła
);

const nukeTheme = MapVisualTheme(
  primary: Color(0xFF334155),        // industrial gray-blue
  backgroundTop: Color(0xFFF1F5F9),
  backgroundBottom: Color(0xFFE2E8F0),
  accent: Color(0xFFEAB308),         // hazard yellow
);

const overpassTheme = MapVisualTheme(
  primary: Color(0xFF475569),        // betonowy szary
  backgroundTop: Color(0xFFF0F9FF),  // bardzo jasny błękit
  backgroundBottom: Color(0xFFE0F2FE),
  accent: Color(0xFF0EA5E9),         // niebieski woda
);

const anubisTheme = MapVisualTheme(
  primary: Color(0xFFB45309),        // złoto-brąz
  backgroundTop: Color(0xFFFFFBEB),
  backgroundBottom: Color(0xFFFEF3C7),
  accent: Color(0xFF0E7490),         // turkusowy akcent
);


