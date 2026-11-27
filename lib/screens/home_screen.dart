import 'package:flutter/material.dart';
import '../centres.dart';
import '../theme.dart';
import '../widgets/pearl_orb.dart';

class HomeScreen extends StatelessWidget {
  final void Function(int tab) onOpenTab;
  final VoidCallback onOpenCreator;

  const HomeScreen({
    super.key,
    required this.onOpenTab,
    required this.onOpenCreator,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'ZACK',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 3,
                    color: ZColors.gold,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Creator Control',
                onPressed: onOpenCreator,
                icon: const Icon(Icons.admin_panel_settings_outlined,
                    color: ZColors.softWhite),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Welcome',
            style: TextStyle(fontSize: 15, color: ZColors.muted),
          ),
          const SizedBox(height: 4),
          const Text(
            'What can ZACK help you with today?',
            style: TextStyle(
              fontSize: 26,
              height: 1.2,
              fontWeight: FontWeight.w700,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 20),
          _Hero(onTalk: () => onOpenTab(2)),
          const SizedBox(height: 26),
          const Text(
            'Your centres',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.95,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (var i = 0; i < centres.length; i++)
                _CentreCard(info: centres[i], onTap: () => onOpenTab(i + 1)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final VoidCallback onTalk;
  const _Hero({required this.onTalk});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 8, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [alpha(ZColors.purple, 0.55), alpha(ZColors.blue, 0.35)],
        ),
        border: Border.all(color: alpha(ZColors.softWhite, 0.12)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ZACK AI Assistant',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ZColors.softWhite,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Your personal assistant for business, safety and learning.',
                  style: TextStyle(fontSize: 13, height: 1.35, color: ZColors.softWhite),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: onTalk,
                  style: FilledButton.styleFrom(
                    backgroundColor: ZColors.gold,
                    foregroundColor: ZColors.midnight,
                  ),
                  child: const Text('Open assistant'),
                ),
              ],
            ),
          ),
          const PearlOrb(size: 130),
        ],
      ),
    );
  }
}

class _CentreCard extends StatelessWidget {
  final CentreInfo info;
  final VoidCallback onTap;
  const _CentreCard({required this.info, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ZColors.card,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: alpha(info.color, 0.2),
                ),
                child: Icon(info.icon, color: info.color),
              ),
              const Spacer(),
              Text(
                info.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: ZColors.softWhite,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                info.subtitle,
                style: const TextStyle(fontSize: 12, color: ZColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
