import 'package:api_task_weekend/framework/repository/auth/model/auth_model.dart';
import 'package:dio/dio.dart';


abstract class AuthContract {
  Future<Empty> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  });

  Future<Empty> login({
    required String email,
    required String password,
  });

  Future<Empty> getProfile();

  Future<Empty> updateProfile({
    String? firstName,
    String? lastName,
    String? phone,
    String? dateOfBirth,
  });

  Future<Empty> uploadProfileImage(FormData formData);

  Future<Empty> logout();
}