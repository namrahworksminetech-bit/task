import 'package:flutter/material.dart';

import '../index.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final features = <_Feature>[
      const _Feature('Profile Card', 'Add & save profiles',
          Icons.badge_outlined, Color(0xFF6750A4), ProfileListScreen()),
      const _Feature('Counter', 'Undo / redo actions',
          Icons.exposure, Color(0xFF00897B), CounterScreen()),
      const _Feature('Users', 'Fetch from API',
          Icons.people_outline, Color(0xFF1E88E5), UserListScreen()),
      const _Feature('Signup Form', 'Validation & routing',
          Icons.app_registration, Color(0xFFE64A19), SignupFormScreen()),
      const _Feature('To-Do', 'Persistent tasks',
          Icons.checklist, Color(0xFF43A047), TodoScreen()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Features')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth > 600 ? 3 : 2;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.05,
            ),
            itemCount: features.length,
            itemBuilder: (_, i) => _FeatureCard(feature: features[i]),
          );
        },
      ),
    );
  }
}

class _Feature {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget page;

  const _Feature(this.title, this.subtitle, this.icon, this.color, this.page);
}

class _FeatureCard extends StatelessWidget {
  final _Feature feature;
  const _FeatureCard({required this.feature});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => feature.page),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: feature.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(feature.icon, color: feature.color, size: 26),
              ),
              const Spacer(),
              Text(feature.title,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text(feature.subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}
