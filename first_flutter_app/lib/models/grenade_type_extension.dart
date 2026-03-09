import 'package:flutter/material.dart';
import 'grenade_type.dart';

extension GrenadeTypeExtension on GrenadeType {
  String get label {
    switch (this) {
      case GrenadeType.smoke:
        return 'Smoke';
      case GrenadeType.flash:
        return 'Flash';
      case GrenadeType.molotov:
        return 'Molotov';
      case GrenadeType.nade:
        return 'Grenade';
    }
  }

  Color get color {
    switch (this) {
      case GrenadeType.smoke:
        return Colors.grey;
      case GrenadeType.flash:
        return Colors.white;
      case GrenadeType.molotov:
        return Colors.red;
      case GrenadeType.nade:
        return Colors.yellow;
    }
  }
}
