import 'package:dio/dio.dart';
import 'package:my_app/core/auth/token_holder.dart';
import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/features/auth/data/loginModel.dart';
import 'package:my_app/features/auth/data/registerModel.dart';

class AuthRepository {
  final Dio _dio;

  AuthRepository() : _dio = ApiClient.instance.dio;

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      'auth/login',
      data: request.toJson(),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
final token = response.data['token'] as String?;
if (token != null) {
  TokenHolder.token = token;
}
// Extract token from Set-Cookie header if present
final setCookieHeaders = response.headers.map['set-cookie'];
if (setCookieHeaders != null) {
  for (var header in setCookieHeaders) {
    final match = RegExp(r'accessToken=([^;]+)').firstMatch(header);
    if (match != null) {
      TokenHolder.token = match.group(1);
      break;
    }
  }
}
      return LoginResponse.fromJson(response.data);
    } else {
      throw Exception(response.data['message'] ?? 'Login failed');
    }
  }

  Future<RegistrationResponse> register(RegistrationRequest request) async {
    final response = await _dio.post(
      'auth/register',
      data: request.toJson(),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegistrationResponse.fromJson(response.data);
    } else {
      throw Exception(response.data['message'] ?? 'Registration failed');
    }
  }
}