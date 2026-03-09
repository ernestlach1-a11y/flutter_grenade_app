import 'package:flutter/material.dart';
import '../../theme/map_theme.dart';
import 'app_header_variant.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final MapVisualTheme theme;
  final AppHeaderVariant variant;

  const AppHeader({
    super.key,
    required this.title,
    required this.theme,
    this.variant = AppHeaderVariant.transparent,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final Color bgColor = switch (variant) {
      AppHeaderVariant.transparent => Colors.transparent,
      AppHeaderVariant.tinted => theme.primary.withOpacity(0.15),
      AppHeaderVariant.solid => theme.primary,
    };

    return AppBar(
      backgroundColor: bgColor,
      elevation: 0,
      title: title,
      foregroundColor: variant == AppHeaderVariant.solid
          ? Colors.white
          : theme.primary,
      titleTextStyle: TextStyle(
        color: variant == AppHeaderVariant.solid ? Colors.white : theme.primary,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
