import 'package:flutter/material.dart';
import '../../../data/grenades_data.dart';
import '../../../models/grenade_type.dart';
import '../../../models/grenade_type_extension.dart';
import '../grenade_details/grenade_details_screen.dart';
import '../../../models/game_map.dart';
import '../../../navigation/custom_page_route.dart';
import '../../../models/game_map_extension.dart';
import '../../../widgets/app/app_scaffold.dart';
import '../../../widgets/app/app_header.dart';
import '../../../widgets/app/app_header_variant.dart';

class GrenadeListScreen extends StatelessWidget {
  final GameMap map;
  final GrenadeType grenadeType;

  const GrenadeListScreen({
    super.key,
    required this.map,
    required this.grenadeType,
  });

  @override
  Widget build(BuildContext context) {
    final filtered = grenades.where((grenade) {
      return grenade.map == map && grenade.type == grenadeType;
    }).toList();

    return AppScaffold(
      mapVisualTheme: map.theme, // 🔥 TU ZMIANA
      appBar: AppHeader(
        theme: map.theme,
        variant: AppHeaderVariant.tinted,
        title: Hero(
          tag: 'grenade-type-${grenadeType.name}',
          child: DefaultTextStyle(
            style: Theme.of(context).textTheme.titleLarge!,
            child: Text(grenadeType.label),
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, kToolbarHeight + 16, 16, 16),
        itemCount: filtered.length,
        itemBuilder: (context, index) {
          final grenade = filtered[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Hero(
                tag: 'grenade-media-${grenade.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(
                    grenade.positionImages.isNotEmpty
                        ? grenade.positionImages.first
                        : 'assets/images/ct_smoke_pos_a.jpeg',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(grenade.name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  CustomPageRoute.fadeSlide(
                    page: GrenadeDetailsScreen(grenade: grenade),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
