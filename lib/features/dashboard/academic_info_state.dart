import 'academic_info_model.dart';

abstract class AcademicInfoState {}

class AcademicInfoInitial extends AcademicInfoState {}

class AcademicInfoLoading extends AcademicInfoState {}

class AcademicInfoSuccess extends AcademicInfoState {
  final AcademicInfoModel academicInfo;
  AcademicInfoSuccess(this.academicInfo);
}

class AcademicInfoError extends AcademicInfoState {
  final String error;
  AcademicInfoError(this.error);
}