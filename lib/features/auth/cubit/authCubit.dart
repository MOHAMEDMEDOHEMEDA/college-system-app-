import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/auth/cubit/authState.dart';
import 'package:my_app/features/auth/data/authRepositery.dart';
import 'package:my_app/features/auth/data/registerModel.dart';


class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit(this.authRepository) : super(AuthInitial());

  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final request = RegistrationRequest(name: name, email: email, password: password);
      final response = await authRepository.register(request);
      
      if (response.success) {
        emit(AuthSuccess(response.message));
      } else {
        emit(AuthError(response.message));
      }
    } catch (e) {
      emit(AuthError(e.toString().replaceAll('Exception: ', '')));
    }
  }
}