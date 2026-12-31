import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/course.dart';
import 'course_data_source.dart';

class CourseApiService implements CourseDataSource {
  CourseApiService(this.baseUrl, {http.Client? client})
      : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Uri _endpoint([String path = '']) => Uri.parse('$baseUrl/courses$path');

  @override
  Future<List<Course>> getCourses() async {
    final response = await _client.get(_endpoint());
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}: Gagal mengambil courses.');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException('Response JSON bukan List.');
    }
    return decoded
        .map((e) => Course.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Course> createCourse(Course course) async {
    final response = await _client.post(
      _endpoint(),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(course.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Course.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    throw Exception('HTTP ${response.statusCode}: Gagal membuat course.');
  }

  @override
  Future<void> updateCourse(int id, Course course) async {
    final response = await _client.put(
      _endpoint('/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(course.toJson()),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('HTTP ${response.statusCode}: Gagal memperbarui course.');
    }
  }

  @override
  Future<void> deleteCourse(int id) async {
    final response = await _client.delete(_endpoint('/$id'));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('HTTP ${response.statusCode}: Gagal menghapus course.');
    }
  }
}
