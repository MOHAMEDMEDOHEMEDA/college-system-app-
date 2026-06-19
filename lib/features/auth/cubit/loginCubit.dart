import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/auth/cubit/loginState.dart';
import 'package:my_app/features/auth/data/authRepositery.dart';
import 'package:my_app/features/auth/data/loginModel.dart';


class LoginCubit extends Cubit<LoginState> {
  final AuthRepository authRepository;

  LoginCubit(this.authRepository) : super(LoginInitial());

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      final request = LoginRequest(email: email, password: password);
      final response = await authRepository.login(request);
      
      if (response.success && response.data != null) {
        emit(LoginSuccess(
          message: response.message, 
          userRole: response.data!.role,
        ));
      } else {
        emit(LoginError(response.message));
      }
    } catch (e) {
      emit(LoginError(e.toString().replaceAll('Exception: ', '')));
    }
  }
}