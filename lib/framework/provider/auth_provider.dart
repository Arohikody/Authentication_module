import 'package:api_task_weekend/framework/repository/auth/contract/auth_contract.dart';
import 'package:api_task_weekend/framework/repository/auth/model/auth_model.dart';
import 'package:api_task_weekend/framework/repository/auth/repo/auth_repo.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import 'package:flutter_riverpod/legacy.dart';

class UIState<T> {
  final bool loading;
  final String? error;
  final T? data;

  UIState({this.loading = false, this.error, this.data});
}

class AuthProvider extends ChangeNotifier {
  final AuthContract repo = AuthRepository();
  UIState<Empty> state = UIState(loading: false, data: null);

  bool get loading => state.loading;

  String? get error => state.error;
  Empty? get data => state.data;


  void setLoading(bool value) {
    state = UIState(loading: value, error: null, data: state.data);
    notifyListeners();
  }

  void setError(String? errorMessage) {
    state = UIState(loading: false, error: errorMessage, data: state.data);
    notifyListeners();
  }

  void setData(Empty data) {
    state = UIState(loading: false, error: null, data: data);
    notifyListeners();
  }

  Future<void> register({required String name, required String email, required String password, required String phone}) async {
    setLoading(true);
    try {
      final res = await repo.register(name: name, email: email, password: password, phone: phone);
      setData(res);
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> login({required String email, required String password}) async {
    setLoading(true);
    try {
      final res = await repo.login(email: email, password: password);
      setData(res);
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<Empty?> fetchProfile() async {
    setLoading(true);
    try {
      final res = await repo.getProfile();

      setData(res);
      return res;
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
      return null;
    }
  }

  Future<void> updateProfile({String? firstName, String? lastName, String? phone, String? dob}) async {
    setLoading(true);
    try {
      final res = await repo.updateProfile(firstName: firstName, lastName: lastName, phone: phone, dateOfBirth: dob);
      setData(res);
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> uploadProfileImage(dynamic filePath) async {
    setLoading(true);
    try {
      final form = FormData.fromMap({
        'profile_image': await MultipartFile.fromFile(filePath, filename: 'upload.jpg'),
      });
      final res = await repo.uploadProfileImage(form);
      setData(res);
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> logout() async {
    setLoading(true);
    try {
      await repo.logout();
      state = UIState(loading: false, error: null, data: null);
      notifyListeners();
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    }
  }
}




 final authProvider = ChangeNotifierProvider<AuthProvider>((ref) =>AuthProvider());


