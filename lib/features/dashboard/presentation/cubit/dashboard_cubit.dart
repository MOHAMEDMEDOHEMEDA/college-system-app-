import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_app/features/dashboard/data/models/mock_dashboard_model.dart';
import 'package:my_app/features/dashboard/data/repositories/mock_dashboard_repository.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final MockDashboardRepository _repository;

  DashboardCubit(this._repository) : super(DashboardInitial());

  Future<void> loadDashboard() async {
    try {
      emit(DashboardLoading());
      final data = await _repository.getDashboardData();
      final schedule = await _repository.getMockWeeklySchedule();
      emit(DashboardLoaded(data: data, schedule: schedule));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
}