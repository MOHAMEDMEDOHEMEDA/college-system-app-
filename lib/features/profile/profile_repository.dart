import 'package:dio/dio.dart';
import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/features/profile/data/user_profile.dart';

class ProfileRepository {
  Future<UserProfile> getUserProfile() async {
    try {
      final response = await ApiClient.instance.dio.get('auth/me');

      if (response.statusCode == 200) {
        final json = response.data;

        // Debug (remove in production)
        print(json);

        if (json is Map<String, dynamic> && json.containsKey('data')) {
          return UserProfile.fromJson(
            json['data'] as Map<String, dynamic>,
          );
        }

        return UserProfile.fromJson(json as Map<String, dynamic>);
      }

      throw Exception('Failed to fetch profile');
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? 'Connection to server failed',
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}