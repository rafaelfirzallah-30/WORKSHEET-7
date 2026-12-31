import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'core/student_identity.dart';
import 'providers/course_provider.dart';
import 'repositories/course_repository.dart';
import 'screens/responsive_shell.dart';
import 'services/course_api_service.dart';
import 'services/course_data_source.dart';

void main() {
  final CourseDataSource dataSource = CourseApiService(AppConfig.apiBaseUrl);
  final repository = CourseRepository(dataSource);
  runApp(
    ChangeNotifierProvider(
      create: (_) => CourseProvider(repository)..loadCourses(),
      child: const CourseDataManagerApp(),
    ),
  );
}

class CourseDataManagerApp extends StatelessWidget {
  const CourseDataManagerApp({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Data Manager - $studentId',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1565C0),
        useMaterial3: true,
      ),
      home: ResponsiveShell(initialIndex: initialIndex),
    );
  }
}
