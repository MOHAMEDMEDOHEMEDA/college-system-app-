import 'package:flutter/material.dart';
import 'package:my_app/features/adminScreen.dart';
import 'package:my_app/features/auth/presentation/loginScreen.dart';
import 'package:my_app/features/auth/presentation/registerScreen.dart';
import 'package:my_app/features/dashboard/main_layout.dart';

class AppRouter {
  static const String login = '/login';
  static const String register = '/register';
  static const String mainLayout = '/mainLayout';
    static const String adminScreen = '/adminScreen';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case mainLayout:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      case adminScreen:
        return MaterialPageRoute(builder: (_) => const FacultyAdminDashboard());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}