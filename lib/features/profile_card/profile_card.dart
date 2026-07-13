import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String designation;
  final String avatarUrl;
  final List<({String label, String value})> stats;

  const ProfileCard({
    super.key,
    required this.name,
    required this.designation,
    required this.avatarUrl,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const avatarSize = 84.0;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Card(
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          color: theme.colorScheme.surfaceContainerHighest,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          theme.colorScheme.primary,
                          theme.colorScheme.tertiary,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 52), 
                  Text(name,
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(designation,
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    child: Row(
                      children: [
                        for (var i = 0; i < stats.length; i++) ...[
                          Expanded(
                            child: Column(
                              children: [
                                Text(stats[i].value,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 2),
                                Text(stats[i].label,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                        color:
                                            theme.colorScheme.onSurfaceVariant)),
                              ],
                            ),
                          ),
                          if (i != stats.length - 1)
                            SizedBox(
                              height: 32,
                              child: VerticalDivider(
                                  width: 1, color: theme.dividerColor),
                            ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              // Overlapping avatar with a ring matching the card colour.
              Positioned(
                top: 64 - avatarSize / 2,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      shape: BoxShape.circle,
                    ),
                    child: _avatar(theme, avatarSize),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar(ThemeData theme, double size) {
    return ClipOval(
      child: Image.network(
        avatarUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) => progress == null
            ? child
            : SizedBox(
                width: size,
                height: size,
                child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2))),
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          color: theme.colorScheme.surfaceContainerHigh,
          child: Icon(Icons.person,
              size: size / 2, color: theme.colorScheme.onSurfaceVariant),
        ),
      ),
    );
  }
}
