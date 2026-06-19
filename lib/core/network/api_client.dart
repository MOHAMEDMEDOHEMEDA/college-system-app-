import 'package:dio/dio.dart';
import 'package:my_app/core/auth/auth_interceptor.dart';

class ApiClient {
  // Private constructor
  ApiClient._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: 'https://facultyapi.ahmed-soliman.me/api/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ))..interceptors.add(AuthInterceptor());
  }

  static final ApiClient _instance = ApiClient._internal();

  late final Dio _dio;

  // Expose the shared Dio instance
  Dio get dio => _dio;

  // Provide a static accessor
  static ApiClient get instance => _instance;
}