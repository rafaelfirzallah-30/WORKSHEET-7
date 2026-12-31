import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:course_explorer/core/student_identity.dart';
import 'package:course_explorer/main.dart';
import 'package:course_explorer/models/course.dart';
import 'package:course_explorer/providers/course_provider.dart';
import 'package:course_explorer/repositories/course_repository.dart';
import 'package:course_explorer/services/course_data_source.dart';

class FakeCourseDataSource implements CourseDataSource {
  FakeCourseDataSource({this.shouldThrow = false});

  final bool shouldThrow;
  int _nextId = 5;
  final List<Course> _rows = [
    const Course(id: 1, code: 'MOB01', title: 'Git & GitHub', credits: 2, status: 'done'),
    const Course(id: 2, code: 'MOB02', title: 'Dart Fundamentals', credits: 2, status: 'done'),
    const Course(id: 3, code: 'MOB03', title: 'Flutter UI', credits: 3, status: 'active'),
    const Course(id: 4, code: 'MOB04', title: 'REST API', credits: 3, status: 'planned'),
  ];

  @override
  Future<List<Course>> getCourses() async {
    if (shouldThrow) throw Exception('HTTP 404: Endpoint tidak ditemukan.');
    return List<Course>.from(_rows);
  }

  @override
  Future<Course> createCourse(Course course) async {
    final created = course.copyWith(id: _nextId++);
    _rows.add(created);
    return created;
  }

  @override
  Future<void> updateCourse(int id, Course course) async {
    final idx = _rows.indexWhere((c) => c.id == id);
    if (idx >= 0) _rows[idx] = course.copyWith(id: id);
  }

  @override
  Future<void> deleteCourse(int id) async {
    _rows.removeWhere((c) => c.id == id);
  }
}

void main() {
  test('Course.fromJson & toJson map REST/Supabase payload cleanly', () {
    final c = Course.fromJson({
      'id': 7,
      'code': 'MOB07',
      'title': 'REST API & Supabase',
      'credits': 3,
    });
    expect(c.id, 7);
    expect(c.status, 'planned');
    expect(c.toJson(), {
      'code': 'MOB07',
      'title': 'REST API & Supabase',
      'credits': 3,
      'status': 'planned',
    });
  });

  test('CourseProvider supports CRUD and removes deleted course from favorites', () async {
    final provider = CourseProvider(CourseRepository(FakeCourseDataSource()));
    await provider.loadCourses();
    expect(provider.courses.length, 4);

    final createErr = await provider.createCourse(
      const Course(code: 'MOB07', title: 'Backend DB', credits: 3, status: 'active'),
    );
    expect(createErr, isNull);
    expect(provider.courses.length, 5);

    final mob01 = provider.courses.firstWhere((c) => c.code == 'MOB01');
    expect(provider.isFavorite('MOB01'), isTrue);
    final delErr = await provider.deleteCourse(mob01);
    expect(delErr, isNull);
    expect(provider.isFavorite('MOB01'), isFalse);
  });

  testWidgets('Course Data Manager displays identity and adapts navigation',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(412, 860);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = CourseRepository(FakeCourseDataSource());
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CourseProvider(repo)..loadCourses(),
        child: const CourseDataManagerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Course Data Manager'), findsOneWidget);
    expect(find.textContaining(studentId), findsWidgets);
    expect(find.textContaining(studentName), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);

    tester.view.physicalSize = const Size(1200, 760);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
  });
}
