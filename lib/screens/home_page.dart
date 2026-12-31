import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../widgets/student_identity_banner.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onExploreCourses,
    required this.onOpenFavorites,
  });

  final VoidCallback onExploreCourses;
  final VoidCallback onOpenFavorites;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final category = screenWidth < 600
        ? 'Compact'
        : screenWidth < 840
            ? 'Medium'
            : 'Expanded';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StudentIdentityBanner(
            trailing: Chip(
              label: Text(category),
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 14),
          if (provider.isLoading)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
            )
          else if (provider.error != null)
            Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.error_outline, color: Colors.red.shade700),
                        const SizedBox(width: 8),
                        const Text(
                          'Gagal Memuat Data Course',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(provider.error!, style: const TextStyle(fontSize: 13)),
                    const SizedBox(height: 10),
                    FilledButton.icon(
                      onPressed: () =>
                          context.read<CourseProvider>().loadCourses(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            LayoutBuilder(
              builder: (context, constraints) {
                final stats = [
                  _StatCard(
                    icon: Icons.menu_book,
                    label: 'Courses',
                    value: '${provider.courses.length}',
                    color: Colors.blue,
                  ),
                  _StatCard(
                    icon: Icons.favorite,
                    label: 'Favorites',
                    value: '${provider.favorites.length}',
                    color: Colors.red,
                    onTap: onOpenFavorites,
                  ),
                ];

                if (constraints.maxWidth < 340) {
                  return Column(
                    children: [
                      stats[0],
                      const SizedBox(height: 10),
                      stats[1],
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: stats[0]),
                    const SizedBox(width: 12),
                    Expanded(child: stats[1]),
                  ],
                );
              },
            ),
            const SizedBox(height: 14),
            for (final course in provider.courses.take(3))
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(
                    course.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    course.status,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: course.status == 'done'
                          ? Colors.teal.shade700
                          : Colors.blue.shade700,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      provider.isFavorite(course.code)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: provider.isFavorite(course.code)
                          ? Colors.red
                          : Colors.grey,
                    ),
                    onPressed: () =>
                        context.read<CourseProvider>().toggleFavorite(course.code),
                  ),
                ),
              ),
          ],
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Arsitektur Course Explorer v2',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      Chip(label: Text('Provider')),
                      Chip(label: Text('Model')),
                      Chip(label: Text('Repository')),
                      Chip(label: Text('Service')),
                      Chip(label: Text('Async State')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: onExploreCourses,
                        icon: const Icon(Icons.explore),
                        label: const Text('Courses'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () =>
                            context.read<CourseProvider>().loadCourses(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Refresh'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final MaterialColor color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.shade50,
                child: Icon(icon, color: color.shade700),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                    ),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
