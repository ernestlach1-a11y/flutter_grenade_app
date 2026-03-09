import 'package:first_flutter_app/theme/map_theme.dart';
import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final MapVisualTheme mapVisualTheme;

  const AppScaffold({
    super.key,
    required this.body,
    required this.mapVisualTheme,
    this.appBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              mapVisualTheme.backgroundTop,
              mapVisualTheme.backgroundBottom,
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: body,
        ),
      ),
    );
  }
}
