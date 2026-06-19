import 'package:equatable/equatable.dart';
import 'enrollment_course_model.dart';

abstract class EnrollmentState extends Equatable {
  const EnrollmentState();

  @override
  List<Object> get props => [];
}

class EnrollmentLoading extends EnrollmentState {}

class EnrollmentSuccess extends EnrollmentState {
  final List<EnrollmentCourseModel> courses;

  EnrollmentSuccess(this.courses);

  @override
  List<Object> get props => [courses];
}

class EnrollmentError extends EnrollmentState {
  final String error;

  EnrollmentError(this.error);

  @override
  List<Object> get props => [error];
}
