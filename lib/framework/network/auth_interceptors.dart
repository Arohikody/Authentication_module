import 'package:api_task_weekend/ui/utils/hive_helpers.dart';
import 'package:dio/dio.dart';


class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {


    final token = await HiveHelper.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }


    super.onRequest(options, handler);
  }

  @override
  void onError( err, ErrorInterceptorHandler handler) {

    if (err.response?.statusCode == 401) {


      HiveHelper.clearTokens( );
    }
    super.onError(err, handler);
  }
}