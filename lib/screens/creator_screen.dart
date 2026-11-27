import 'package:flutter/material.dart';
import '../theme.dart';

/// Locked placeholder. Real creator sign-in is a later stage and will use a
/// protected backend. A name alone will never unlock this screen.
class CreatorScreen extends StatelessWidget {
  const CreatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Creator Control'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.lock_outline_rounded,
                size: 48, color: ZColors.gold),
            const SizedBox(height: 16),
            const Text(
              'Locked',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: ZColors.softWhite,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Creator sign-in is not built yet. It will use secure '
              'authentication with a protected backend. A name alone will '
              'never unlock this area.',
              style: TextStyle(fontSize: 14, height: 1.4, color: ZColors.muted),
            ),
            const SizedBox(height: 22),
            const Text(
              'Planned: dashboard, user management, app settings.',
              style: TextStyle(fontSize: 14, color: ZColors.softWhite),
            ),
          ],
        ),
      ),
    );
  }
}
