import 'game_map.dart';
import '../theme/map_theme.dart';

extension GameMapExtension on GameMap {
  String get label {
    switch (this) {
      case GameMap.mirage:
        return 'Mirage';
      case GameMap.inferno:
        return 'Inferno';
      case GameMap.nuke:
        return 'Nuke';
      case GameMap.ancient:
        return 'Ancient';
      case GameMap.dust2:
        return 'Dust2';
      case GameMap.overpass:
        return 'Overpass';
      case GameMap.anubis:
        return 'Anubis';
    }
  }

  String get imagePath {
    return 'assets/images/$name.jpeg';
  }
}

extension GameMapTheme on GameMap {
  MapVisualTheme get theme {
    switch (this) {
      case GameMap.dust2:
        return dust2Theme;
      case GameMap.ancient:
        return ancientTheme;
      case GameMap.overpass:
        return overpassTheme;
      case GameMap.anubis:
        return anubisTheme;
      case GameMap.mirage:
        return mirageTheme;
      case GameMap.inferno:
        return infernoTheme;
      case GameMap.nuke:
        return nukeTheme;
    }
  }
}

