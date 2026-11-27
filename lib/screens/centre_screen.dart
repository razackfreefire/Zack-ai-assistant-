import 'package:flutter/material.dart';
import '../centres.dart';
import '../theme.dart';
import '../widgets/pearl_orb.dart';

/// Screen shell for a centre. Features are listed as PLANNED only.
class CentreScreen extends StatelessWidget {
  final CentreInfo info;
  final bool showPearl;

  const CentreScreen({super.key, required this.info, this.showPearl = false});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          if (showPearl)
            const Center(child: PearlOrb(size: 190))
          else
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: alpha(info.color, 0.2),
                ),
                child: Icon(info.icon, color: info.color, size: 32),
              ),
            ),
          const SizedBox(height: 18),
          Text(
            info.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 4),
          Text(info.subtitle,
              style: const TextStyle(fontSize: 14, color: ZColors.muted)),
          if (showPearl) ...[
            const SizedBox(height: 8),
            const Text(
              'Temporary pearl. Final design comes after your reference.',
              style: TextStyle(fontSize: 12, color: ZColors.gold),
            ),
          ],
          const SizedBox(height: 18),
          const _StatusNote(),
          const SizedBox(height: 18),
          const Text(
            'Planned features',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 8),
          for (final f in info.features)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.radio_button_unchecked,
                      size: 18, color: info.color),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(f,
                        style: const TextStyle(
                            fontSize: 14, color: ZColors.softWhite)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StatusNote extends StatelessWidget {
  const _StatusNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: alpha(ZColors.gold, 0.12),
        border: Border.all(color: alpha(ZColors.gold, 0.4)),
      ),
      child: const Text(
        'Not built yet. This screen is only the layout. None of the features below work yet.',
        style: TextStyle(fontSize: 13, height: 1.35, color: ZColors.softWhite),
      ),
    );
  }
}
