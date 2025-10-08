import 'package:api_task_weekend/framework/network/dio_client.dart';
import 'package:api_task_weekend/framework/repository/auth/contract/auth_contract.dart';
import 'package:api_task_weekend/framework/repository/auth/model/auth_model.dart';
import 'package:api_task_weekend/ui/utils/hive_helpers.dart';
import 'package:dio/dio.dart';


class AuthRepository implements AuthContract {
  final Dio _dio = DioClient.dio();

  @override
  Future<Empty> register({


    required String name,
    required String email,

    required String password,
    required String phone,
  }) async {
    final data = {
      'username': name,
      'email': email,
      'password': password,
      'phone': phone,
    };
    try {
      final resp = await _dio.post('http://192.168.1.113:3000/auth/register', data: data);
      final model = Empty.fromJson(Map<String, dynamic>.from(resp.data));


      final token = model.data?.tokens?.accessToken;
      final refresh = model.data?.tokens?.refreshToken;


      if (token != null) await HiveHelper.saveAccessToken(token);
      if (refresh != null) await HiveHelper.saveRefreshToken(refresh);
      return model;
    } catch (e) {
      final message = _extractMessage(e);

      throw Exception(message);
    }
  }

  @override
  @override
  Future<Empty> login({required String email, required String password}) async {
    try {
      final resp = await _dio.post("/auth/login", data: {
        'username': email,
        'password': password,
      });
      final model = Empty.fromJson(Map<String, dynamic>.from(resp.data));
      final token = model.data?.tokens?.accessToken;
      final refresh = model.data?.tokens?.refreshToken;

      if (token != null) await HiveHelper.saveAccessToken(token);
      if (refresh != null) await HiveHelper.saveRefreshToken(refresh);
      return model;
    } catch (e) {
      final message = _extractMessage(e);
      throw Exception(message);
    }
  }


  @override
  Future<Empty> getProfile() async {
    try {
      final resp = await _dio.get('http://192.168.1.113:3000/auth/profile');
      return Empty.fromJson(Map<String, dynamic>.from(resp.data));
    } catch (e) {
      throw Exception(_extractMessage(e));
    }
  }

  @override
  Future<Empty> updateProfile({
    String? firstName,
    String? lastName,
    String? phone,
    String? dateOfBirth,
  }) async {
    final body = {
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (phone != null) 'phone': phone,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
    };
    try {
      final resp = await _dio.put('http://192.168.1.113:3000/auth/profile', data: body);
      return Empty.fromJson(Map<String, dynamic>.from(resp.data));
    } catch (e) {
      throw Exception(_extractMessage(e));
    }
  }

  @override
  Future<Empty> uploadProfileImage(FormData formData) async {
    try {
      final resp = await _dio.post('http://192.168.1.113:3000/auth/profile/upload', data: formData);
      return Empty.fromJson(Map<String, dynamic>.from(resp.data));
    } catch (e) {
      throw Exception(_extractMessage(e));
    }
  }

  @override
  Future<Empty> logout() async {
    try {
      final resp = await _dio.post('http://192.168.1.113:3000/auth/logout');
      await HiveHelper.clearTokens();
      return Empty.fromJson(Map<String, dynamic>.from(resp.data));
    }  catch (e) {

      throw Exception(_extractMessage(e));

    }
  }

  String? _extractMessage(e) {
    try {
      final data = e.response?.data;
      if (data is Map && data.containsKey('message')) {
        return data['message'].toString();
      } else if (data is Map && data.containsKey('errors')) {
        return data['errors'].toString();
      } else {
        return e.message;
      }
    } catch (_) {
      return e.message;
    }
  }
}