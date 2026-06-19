import 'enrollment_course_model.dart';
import 'enrollment_repository.dart';

class MockEnrollmentRepository implements EnrollmentRepository {
  @override
  Future<List<EnrollmentCourseModel>> fetchAvailableCourses() async {
    // Simulated network delay
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return [
      EnrollmentCourseModel(
        id: 'c1',
        title: 'Introduction to Flutter',
        code: 'FLUT101',
        credits: 3,
      ),
      EnrollmentCourseModel(
        id: 'c2',
        title: 'Advanced Dart Programming',
        code: 'DART201',
        credits: 4,
      ),
      EnrollmentCourseModel(
        id: 'c3',
        title: 'Mobile UI/UX Design',
        code: 'DES301',
        credits: 2,
      ),
    ];
  }

  @override
  Future<void> enrollInCourse(String courseId) async {
    // Simulate enrollment delay
    await Future<void>.delayed(const Duration(milliseconds: 300));
    // No actual backend; assume success
  }
}