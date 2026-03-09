import 'game_map.dart';
import 'grenade_type.dart';

class GrenadeModel {
  final String id;
  final String name;
  final GameMap map;
  final GrenadeType type;
  final List<String> positionImages; //obraz pozycji na mapie
  final String? throwVideo; // wideo z rzutem granatu

  const GrenadeModel({
    required this.id,
    required this.name,
    required this.map,
    required this.type,
    required this.positionImages,
    this.throwVideo,
  });
}
