import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../../../models/grenade_model.dart';
import '../../../models/game_map_extension.dart';
import '../../../models/grenade_type_extension.dart';
import '../../../widgets/grenade_throw_video.dart';
import '../../../widgets/grenade_position_carousel.dart';
import '../../../widgets/app/app_scaffold.dart';
import '../../../widgets/app/app_header.dart';
import '../../../widgets/app/app_header_variant.dart';

class GrenadeDetailsScreen extends StatelessWidget {
  final GrenadeModel grenade;

  const GrenadeDetailsScreen({super.key, required this.grenade});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      mapVisualTheme: grenade.map.theme,
      appBar: AppHeader(
        theme: grenade.map.theme,
        variant: AppHeaderVariant.tinted,
        title: Hero(
          tag: 'grenade-title-${grenade.id}',
          child: DefaultTextStyle(
            style: Theme.of(context).textTheme.titleLarge!,
            child: Text(grenade.name),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, kToolbarHeight + 16, 16, 16),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                grenade.map.label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                grenade.type.label,
                style: const TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),
              const Text(
                'Pozycja gracza',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              if (grenade.positionImages.isNotEmpty)
                GrenadePositionCarousel(images: grenade.positionImages)
              else
                _placeholder(160, 'Brak obrazów pozycji'),

              const SizedBox(height: 24),
              const Text(
                'Miejsce rzutu',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              if (!kIsWeb && grenade.throwVideo != null)
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: GrenadeThrowVideo(videoPath: grenade.throwVideo!),
                )
              else
                _placeholder(200, 'Wideo dostępne na mobile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _placeholder(double height, String text) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(child: Text(text)),
    );
  }
}
