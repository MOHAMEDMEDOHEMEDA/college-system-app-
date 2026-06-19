import 'package:dio/dio.dart';
import 'package:my_app/core/auth/token_holder.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = TokenHolder.token;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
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
    handler.next(response);
  }
}
