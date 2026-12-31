import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/student_identity.dart';
import 'providers/course_provider.dart';
import 'repositories/course_repository.dart';
import 'screens/responsive_shell.dart';
import 'services/course_service.dart';

void main() {
  runApp(const CourseExplorerApp());
}

class CourseExplorerApp extends StatelessWidget {
  const CourseExplorerApp({
    super.key,
    this.initialIndex = 0,
    this.autoLoad = true,
  });

  final int initialIndex;
  final bool autoLoad;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CourseProvider(CourseRepository(CourseService())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Course Explorer v2 - $studentId',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF1565C0),
          useMaterial3: true,
        ),
        home: ResponsiveShell(initialIndex: initialIndex, autoLoad: autoLoad),
      ),
    );
  }
}
