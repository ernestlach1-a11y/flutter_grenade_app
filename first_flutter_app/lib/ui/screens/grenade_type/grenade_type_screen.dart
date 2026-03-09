import 'package:flutter/material.dart';
import '../../../models/game_map.dart';
import '../../../models/game_map_extension.dart';
import '../../../models/grenade_type.dart';
import '../../../widgets/grenade_tile.dart';
import '../grenade_list/grenade_list_screen.dart';
import '../../../navigation/custom_page_route.dart';
import '../../../widgets/app/app_scaffold.dart';
import '../../../widgets/app/app_header.dart';
import '../../../widgets/app/app_header_variant.dart';


class GrenadeTypeScreen extends StatelessWidget {
  final GameMap map;

  const GrenadeTypeScreen({super.key, required this.map});

  @override
  Widget build(BuildContext context) {
    final grenadeTypes = GrenadeType.values;

    return AppScaffold(
      mapVisualTheme: map.theme,
      appBar: AppHeader(
        theme: map.theme,
        variant: AppHeaderVariant.tinted,
        title: Hero(
          tag: 'map-${map.name}',
          child: DefaultTextStyle(
            style: Theme.of(context).textTheme.titleLarge!,
            child: Text(map.label),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: grenadeTypes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final type = grenadeTypes[index];

            return GrenadeTile(
              grenadeType: type,
              onTap: () {
                Navigator.push(
                  context,
                  CustomPageRoute.fadeSlide(
                    page: GrenadeListScreen(map: map, grenadeType: type),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
