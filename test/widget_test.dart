import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:course_explorer/core/student_identity.dart';
import 'package:course_explorer/main.dart';
import 'package:course_explorer/models/course.dart';
import 'package:course_explorer/providers/course_provider.dart';
import 'package:course_explorer/repositories/course_repository.dart';
import 'package:course_explorer/services/course_service.dart';

void main() {
  test('Course.fromJson parses typed model correctly', () {
    final course = Course.fromJson({
      'code': 'MOB05',
      'title': 'State Management',
      'credits': 3,
      'status': 'active',
      'category': 'Arsitektur State',
    });
    expect(course.code, 'MOB05');
    expect(course.credits, 3);
    expect(course.status, 'active');
  });

  test('CourseProvider manages favorites and async error state', () async {
    final provider = CourseProvider(CourseRepository(CourseService()));
    final initialFavs = provider.favorites.length;
    provider.toggleFavorite('MOB03');
    expect(provider.isFavorite('MOB03'), isTrue);
    expect(provider.favorites.length, initialFavs + 1);

    await provider.loadCourses(simulateError: true);
    expect(provider.isLoading, isFalse);
    expect(provider.error, isNotNull);
  });

  testWidgets('Course Explorer v2 displays identity and adapts navigation',
      (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(412, 860);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const CourseExplorerApp());
    await tester.pumpAndSettle();

    expect(find.text('Course Explorer v2'), findsOneWidget);
    expect(find.textContaining(studentId), findsWidgets);
    expect(find.textContaining(studentName), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    // Expanded layout (>= 840 px) -> NavigationRail
    tester.view.physicalSize = const Size(1200, 760);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
