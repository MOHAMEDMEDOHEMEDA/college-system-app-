import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_app/core/auth/token_holder.dart';
import 'package:my_app/features/dashboard/data/models/schedule_response.dart';
import 'package:my_app/features/dashboard/data/repositories/schedule_repository.dart';

part 'schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  final ScheduleRepository _repository;

  ScheduleCubit(this._repository) : super(ScheduleInitial());

  /// Loads the weekly schedule for the currently authenticated student.
  Future<void> loadWeeklySchedule() async {
    try {
      emit(ScheduleLoading());

      // Retrieve the current student ID from the token holder or any other auth source.
      // For this example we assume the token itself contains the studentId,
      // otherwise replace this with the appropriate method to obtain it.
      final studentId = await TokenHolder.getToken(); // adjust as needed

      final ScheduleResponse schedule = await _repository.getWeeklySchedule(studentId ?? '');
      emit(ScheduleLoaded(schedule));
    } catch (e) {
      emit(ScheduleError(e.toString()));
    }
  }
}