abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String message;
  final String userRole; // Helpful to pass the user role (student) for navigation routing

  LoginSuccess({required this.message, required this.userRole});
}

class LoginError extends LoginState {
  final String error;
  LoginError(this.error);
}