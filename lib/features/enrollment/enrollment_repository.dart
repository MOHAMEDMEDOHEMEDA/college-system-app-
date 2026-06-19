import 'package:dio/dio.dart';
import 'package:my_app/core/network/api_client.dart';
import 'enrollment_course_model.dart';

class EnrollmentRepository {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<EnrollmentCourseModel>> fetchAvailableCourses() async {
    final response = await _dio.get('courses/available');
    final List data = response.data as List;
    return data.map((e) => EnrollmentCourseModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> enrollInCourse(String courseId) async {
    await _dio.post('courses/enroll', data: {'courseId': courseId});
  }
}