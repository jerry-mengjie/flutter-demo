import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../widgets/page_layout.dart';
import 'memory_leak_demo_pages.dart';

class MemoryLeakTabPage extends StatelessWidget {
  const MemoryLeakTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return PageLayout(
      title: strings.tr('memoryLeak.title'),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _LeakCard(
            icon: Icons.timer,
            title: strings.tr('memoryLeak.timerTitle'),
            subtitle: strings.tr('memoryLeak.timerSubtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TimerLeakPage()),
            ),
          ),
          _LeakCard(
            icon: Icons.stream,
            title: strings.tr('memoryLeak.streamTitle'),
            subtitle: strings.tr('memoryLeak.streamSubtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const StreamLeakPage()),
            ),
          ),
          _LeakCard(
            icon: Icons.text_fields,
            title: strings.tr('memoryLeak.textControllerTitle'),
            subtitle: strings.tr('memoryLeak.textControllerSubtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TextControllerLeakPage()),
            ),
          ),
          _LeakCard(
            icon: Icons.animation,
            title: strings.tr('memoryLeak.animationTitle'),
            subtitle: strings.tr('memoryLeak.animationSubtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AnimationLeakPage()),
            ),
          ),
          _LeakCard(
            icon: Icons.hearing,
            title: strings.tr('memoryLeak.listenerTitle'),
            subtitle: strings.tr('memoryLeak.listenerSubtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ListenerLeakPage()),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeakCard extends StatelessWidget {
  const _LeakCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
