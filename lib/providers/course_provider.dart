import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';

class CourseProvider extends ChangeNotifier {
  CourseProvider(this.repository);

  final CourseRepository repository;

  List<Course> courses = [];
  final Set<String> favorites = {'MOB01', 'MOB03'};
  bool isLoading = false;
  bool isSaving = false;
  String? error;

  List<Course> get favoriteCourses =>
      courses.where((c) => favorites.contains(c.code)).toList();

  bool isFavorite(String code) => favorites.contains(code);

  void toggleFavorite(String code) {
    if (favorites.contains(code)) {
      favorites.remove(code);
    } else {
      favorites.add(code);
    }
    notifyListeners();
  }

  Future<void> loadCourses() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      courses = await repository.getCourses();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> createCourse(Course course) async {
    if (isSaving) return 'Sedang menyimpan...';
    isSaving = true;
    notifyListeners();
    try {
      await repository.createCourse(course);
      await loadCourses();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<String?> updateCourse(int id, Course course) async {
    if (isSaving) return 'Sedang menyimpan...';
    isSaving = true;
    notifyListeners();
    try {
      await repository.updateCourse(id, course);
      await loadCourses();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<String?> deleteCourse(Course course) async {
    final id = course.id;
    if (id == null) return 'ID course tidak valid.';
    if (isSaving) return 'Sedang memproses...';
    isSaving = true;
    notifyListeners();
    try {
      await repository.deleteCourse(id);
      favorites.remove(course.code);
      await loadCourses();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }
}
