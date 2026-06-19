import 'package:flutter_bloc/flutter_bloc.dart';
import 'academic_info_repository.dart';
import 'academic_info_state.dart';

class AcademicInfoCubit extends Cubit<AcademicInfoState> {
  final AcademicInfoRepository _repository;

  AcademicInfoCubit(this._repository) : super(AcademicInfoInitial());

  Future<void> loadAcademicInfo() async {
    emit(AcademicInfoLoading());
    try {
      final info = await _repository.fetchAcademicInfo();
      emit(AcademicInfoSuccess(info));
    } catch (e) {
      emit(AcademicInfoError(e.toString()));
    }
  }
}