import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/profile/data/user_profile.dart';
import 'package:my_app/features/profile/profile_repository.dart';
import 'package:my_app/features/profile/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;

  ProfileCubit(this._repository) : super(ProfileInitial());

  Future<void> fetchProfile() async {
    emit(ProfileLoading());
    try {
      final UserProfile profile = await _repository.getUserProfile();
      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}