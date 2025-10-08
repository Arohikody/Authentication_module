import 'package:api_task_weekend/framework/network/auth_interceptors.dart';
import 'package:dio/dio.dart';


class DioClient {
  static Dio dio() {
    final dio = Dio(BaseOptions(

      baseUrl: "http://192.168.1.113:3000/api",

      // baseUrl: "http://192.168.1.113:3000/api/auth/login",
      connectTimeout: Duration(milliseconds: 15000),
      receiveTimeout: Duration(milliseconds: 15000),

      headers: {'Content-type': 'application/json'},
    ));
    dio.interceptors.add(AuthInterceptor());



    return dio;

  }


}
