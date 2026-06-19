import 'dart:async';
import 'package:my_app/features/dashboard/data/models/mock_dashboard_model.dart';

class MockDashboardRepository {
  /// Simulates fetching the student dashboard data.
  Future<StudentDashboardData> getDashboardData() async {
    // Simulate network latency
    await Future.delayed(const Duration(seconds: 1));
    return StudentDashboardData(
      studentName: 'Mohamed',
      major: 'Computer Science',
      currentSemester: 'Fall 2026',
      cgpa: '3.84',
      completedCredits: 98,
      academicStanding: 'Excellent',
    );
  }

  /// Simulates fetching a weekly schedule with the exact nested structure.
  Future<List<Map<String, dynamic>>> getMockWeeklySchedule() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {
        'day': 'sunday',
        'slots': [
          {
            'startTime': '08:30',
            'endTime': '10:00',
            'subject': 'Mobile Application Development',
            'room': 'Lab 4',
          },
          {
            'startTime': '10:15',
            'endTime': '11:45',
            'subject': 'Advanced Database Systems',
            'room': 'Hall B',
          },
        ],
      },
      {
        'day': 'tuesday',
        'slots': [
          {
            'startTime': '12:00',
            'endTime': '13:30',
            'subject': 'Software Architecture',
            'room': 'Hall C',
          },
        ],
      },
    ];
  }
}