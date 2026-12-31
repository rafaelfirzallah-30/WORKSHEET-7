import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/student_identity.dart';
import '../providers/course_provider.dart';
import 'courses_page.dart';
import 'favorites_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({
    super.key,
    this.initialIndex = 0,
    this.autoLoad = true,
  });

  final int initialIndex;
  final bool autoLoad;

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  late int _selectedIndex = widget.initialIndex;

  @override
  void initState() {
    super.initState();
    if (widget.autoLoad) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        context.read<CourseProvider>().loadCourses();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final favCount = context.select<CourseProvider, int>(
      (p) => p.favorites.length,
    );

    final pages = [
      HomePage(
        onExploreCourses: () => setState(() => _selectedIndex = 1),
        onOpenFavorites: () => setState(() => _selectedIndex = 2),
      ),
      const CoursesPage(),
      const FavoritesPage(),
      const ProfilePage(),
    ];

    final scheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 840;
        final appBar = AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Course Explorer v2'),
              Text(
                studentHeaderLabel,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          backgroundColor: scheme.primary,
          foregroundColor: Colors.white,
        );

        final favIcon = Badge(
          isLabelVisible: favCount > 0,
          label: Text('$favCount'),
          child: const Icon(Icons.favorite_outline),
        );
        final favSelectedIcon = Badge(
          isLabelVisible: favCount > 0,
          label: Text('$favCount'),
          child: const Icon(Icons.favorite),
        );

        if (!isExpanded) {
          return Scaffold(
            appBar: appBar,
            body: SafeArea(child: pages[_selectedIndex]),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school),
                  label: 'Courses',
                ),
                NavigationDestination(
                  icon: favIcon,
                  selectedIcon: favSelectedIcon,
                  label: 'Favorites',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: appBar,
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                labelType: NavigationRailLabelType.all,
                destinations: [
                  const NavigationRailDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: Text('Home'),
                  ),
                  const NavigationRailDestination(
                    icon: Icon(Icons.school_outlined),
                    selectedIcon: Icon(Icons.school),
                    label: Text('Courses'),
                  ),
                  NavigationRailDestination(
                    icon: favIcon,
                    selectedIcon: favSelectedIcon,
                    label: const Text('Favorites'),
                  ),
                  const NavigationRailDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: Text('Profile'),
                  ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: pages[_selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}
