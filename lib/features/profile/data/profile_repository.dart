import 'package:dio/dio.dart';
import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/features/profile/profile_response.dart';
import 'package:my_app/core/auth/token_holder.dart';

class ProfileRepository {
  final Dio _dio;

  ProfileRepository() : _dio = ApiClient.instance.dio;

  Future<ProfileResponse> fetchProfile() async {
    final token = await TokenHolder.getToken();
    final response = await _dio.get(
      'auth/me',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return ProfileResponse.fromJson(response.data);
  }
}