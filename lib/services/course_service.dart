import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/course.dart';

class CourseService {
  CourseService({this.assetPath = 'assets/data/student_data.json'});

  final String assetPath;

  Future<List<Course>> loadCourses({bool simulateError = false}) async {
    if (simulateError) {
      throw Exception('Gagal memuat data course dari CourseService (simulasi error).');
    }
    final jsonString = await rootBundle.loadString(assetPath);
    final data = jsonDecode(jsonString) as Map<String, dynamic>;
    final list = data['courses'] as List<dynamic>;
    return list
        .map((e) => Course.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
