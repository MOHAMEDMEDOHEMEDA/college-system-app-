import 'package:flutter_bloc/flutter_bloc.dart';
import 'enrollment_state.dart';
import 'enrollment_repository.dart';
import 'enrollment_course_model.dart';

class EnrollmentCubit extends Cubit<EnrollmentState> {
  final EnrollmentRepository _repository;

  EnrollmentCubit(this._repository) : super(EnrollmentLoading());

  Future<void> loadCourses() async {
    emit(EnrollmentLoading());
    try {
      final courses = await _repository.fetchAvailableCourses();
      emit(EnrollmentSuccess(courses));
    } catch (e) {
      emit(EnrollmentError(e.toString()));
    }
  }

  Future<void> enroll(String courseId) async {
    emit(EnrollmentLoading());
    try {
      await _repository.enrollInCourse(courseId);
      // Reload courses after enrollment
      await loadCourses();
    } catch (e) {
      emit(EnrollmentError(e.toString()));
    }
  }
}