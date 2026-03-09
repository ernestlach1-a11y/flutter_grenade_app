import 'package:flutter/material.dart';
import '../../../data/maps_data.dart';
import '../../../models/game_map.dart';
import '../../../widgets/map_tile.dart';
import '../grenade_type/grenade_type_screen.dart';
import '../../../navigation/custom_page_route.dart';

class MapsScreen extends StatelessWidget {
  const MapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: const Text('Wybierz mapę')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: maps.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final GameMap map = maps[index];

            return MapTile(
              map: map,
              onTap: () {
                Navigator.push(
                  context,
                  CustomPageRoute.fadeSlide(
                    page: GrenadeTypeScreen(map: map),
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
