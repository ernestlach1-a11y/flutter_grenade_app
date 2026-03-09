import 'package:flutter/material.dart';
import '../models/grenade_type.dart';
import '../models/grenade_type_extension.dart';

class GrenadeTile extends StatelessWidget {
  final GrenadeType grenadeType;
  final VoidCallback onTap;

  const GrenadeTile({
    super.key,
    required this.grenadeType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'grenade-type-${grenadeType.name}',
      child: Material(
        color: grenadeType.color.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Center(
            child: Text(
              grenadeType.label,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
