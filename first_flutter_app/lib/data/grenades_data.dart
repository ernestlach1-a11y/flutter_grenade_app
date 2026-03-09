import '../models/grenade_model.dart';
import '../models/grenade_type.dart';
import '../models/game_map.dart';

final List<GrenadeModel> grenades = [
  GrenadeModel(
    id: 'mirage_smoke_ct',
    map: GameMap.ancient,
    type: GrenadeType.smoke,
    name: 'CT Smoke',
    positionImages: [
      'assets/images/ct_smoke_pos_a.jpeg',
      'assets/images/ct_smoke_pos_a.jpeg',
    ],
    throwVideo: 'assets/videos/grenades/ct_smoke.mp4',
  ),
  GrenadeModel(
    id: 'mirage_smoke_ramp',
    map: GameMap.mirage,
    type: GrenadeType.smoke,
    name: 'Ramp Smoke ASDKPK Apokds ASPodk',
    positionImages: [
      'assets/images/ramp_smoke_pos_a.jpeg',
      'assets/images/ramp_smoke_pos_b.jpeg',
    ],
    throwVideo: 'assets/videos/a_smoke.mp4',
  ),
  GrenadeModel(
    id: 'inferno_smoke_ramp',
    map: GameMap.inferno,
    type: GrenadeType.smoke,
    name: 'Ramp Smoke ASDKPK Apokds ASPodk',
    positionImages: [
      'assets/images/ramp_smoke_pos_a.jpeg',
      'assets/images/ramp_smoke_pos_b.jpeg',
    ],
    throwVideo: 'assets/videos/a_smoke.mp4',
  ),
  GrenadeModel(
    id: 'nuke_smoke_ramp',
    map: GameMap.nuke,
    type: GrenadeType.smoke,
    name: 'Ramp Smoke ASDKPK Apokds ASPodk',
    positionImages: [
      'assets/images/ramp_smoke_pos_a.jpeg',
      'assets/images/ramp_smoke_pos_b.jpeg',
    ],
    throwVideo: 'assets/videos/a_smoke.mp4',
  ),
  GrenadeModel(
    id: 'dust2_smoke_ramp',
    map: GameMap.dust2,
    type: GrenadeType.smoke,
    name: 'Ramp Smoke ASDKPK Apokds ASPodk',
    positionImages: [
      'assets/images/ramp_smoke_pos_a.jpeg',
      'assets/images/ramp_smoke_pos_b.jpeg',
    ],
    throwVideo: 'assets/videos/a_smoke.mp4',
  ),
  GrenadeModel(
    id: 'overpass_smoke_ramp',
    map: GameMap.overpass,
    type: GrenadeType.smoke,
    name: 'Ramp Smoke ASDKPK Apokds ASPodk',
    positionImages: [
      'assets/images/ramp_smoke_pos_a.jpeg',
      'assets/images/ramp_smoke_pos_b.jpeg',
    ],
    throwVideo: 'assets/videos/a_smoke.mp4',
  ),
  GrenadeModel(
    id: 'anubis_smoke_ramp',
    map: GameMap.anubis,
    type: GrenadeType.smoke,
    name: 'Ramp Smoke ASDKPK Apokds ASPodk',
    positionImages: [
      'assets/images/ramp_smoke_pos_a.jpeg',
      'assets/images/ramp_smoke_pos_b.jpeg',
    ],
    throwVideo: 'assets/videos/a_smoke.mp4',
  ),
];
