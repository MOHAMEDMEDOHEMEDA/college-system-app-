import 'package:dio/dio.dart';
import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/features/dashboard/data/models/schedule_response.dart';

class ScheduleRepository {
  final Dio _dio;

  ScheduleRepository() : _dio = ApiClient.instance.dio;

  /// Fetches the weekly schedule for a given student.
  /// The API expects the studentId as a query parameter.
  Future<ScheduleResponse> getWeeklySchedule(String studentId) async {
    final response = await _dio.get(
      'schedules/weekly',
      queryParameters: {'studentId': studentId},
    );

    // Assuming the API returns a JSON object that matches ScheduleResponse
    return ScheduleResponse.fromJson(response.data as Map<String, dynamic>);
  }
}