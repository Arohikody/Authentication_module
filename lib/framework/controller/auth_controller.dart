//
// import 'package:api_task_weekend/ui/login_screen.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_flutter/adapters.dart';
//
//
//
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//
//   await Hive.initFlutter();
//   await Hive.openBox('authBox');
//
//   runApp(ProviderScope(child: MyApp()));
// }
//
//
// class MyApp extends StatelessWidget {
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//
//       home: LoginScreen(),
//     );
//   }
// }
//
//
//
// import 'package:api_task_weekend/ui/utils/hive_helpers.dart';
//
// import 'package:dio/dio.dart';
//
//
// class AuthInterceptor extends Interceptor {
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
//
//
//     final token = await HiveHelper.getAccessToken();
//     if (token != null) {
//       options.headers['Authorization'] = 'Bearer $token';
//     }
//     super.onRequest(options, handler);
//   }
//
//   @override
//   void onError( err, ErrorInterceptorHandler handler) {
//
//     if (err.response?.statusCode == 401) {
//
//
//       HiveHelper.clearTokens( );
//     }
//     super.onError(err, handler);
//   }
// }
//
//
// //this is my dio interceptors
//
// import 'package:api_task_weekend/framework/network/auth_interceptors.dart';
// import 'package:dio/dio.dart';
//
//
// class DioClient {
//   static Dio dio() {
//     final dio = Dio(BaseOptions(
//       baseUrl: "http://192.168.1.113:3000/api/auth/login",
//       connectTimeout: Duration(milliseconds: 15000),
//       receiveTimeout: Duration(milliseconds: 15000),
//       headers: {'Content-type': 'application/json'},
//     ));
//     dio.interceptors.add(AuthInterceptor());
//     return dio;
//   }
// }
// //this is my dio client
//
// import 'package:api_task_weekend/framework/repository/auth/contract/auth_contract.dart';
// import 'package:api_task_weekend/framework/repository/auth/model/auth_model.dart';
// import 'package:api_task_weekend/framework/repository/auth/repo/auth_repo.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
//
// import 'package:flutter_riverpod/legacy.dart';
//
// class UIState<T> {
//   final bool loading;
//   final String? error;
//   final T? data;
//
//   UIState({this.loading = false, this.error, this.data});
// }
//
// class AuthProvider extends ChangeNotifier {
//   final AuthContract repo = AuthRepository();
//   UIState<Empty> state = UIState(loading: false, data: null);
//
//   bool get loading => state.loading;
//
//   String? get error => state.error;
//   Empty? get data => state.data;
//
//
//   void setLoading(bool value) {
//     state = UIState(loading: value, error: null, data: state.data);
//     notifyListeners();
//   }
//
//   void setError(String? errorMessage) {
//     state = UIState(loading: false, error: errorMessage, data: state.data);
//     notifyListeners();
//   }
//
//   void setData(Empty data) {
//     state = UIState(loading: false, error: null, data: data);
//     notifyListeners();
//   }
//
//   Future<void> register({required String name, required String email, required String password, required String phone}) async {
//     setLoading(true);
//     try {
//       final res = await repo.register(name: name, email: email, password: password, phone: phone);
//       setData(res);
//     } catch (e) {
//       setError(e.toString().replaceAll('Exception: ', ''));
//     }
//   }
//
//   Future<void> login({required String email, required String password}) async {
//     setLoading(true);
//     try {
//       final res = await repo.login(email: email, password: password);
//       setData(res);
//     } catch (e) {
//       setError(e.toString().replaceAll('Exception: ', ''));
//     }
//   }
//
//   Future<Empty?> fetchProfile() async {
//     setLoading(true);
//     try {
//       final res = await repo.getProfile();
//
//       setData(res);
//       return res;
//     } catch (e) {
//       setError(e.toString().replaceAll('Exception: ', ''));
//       return null;
//     }
//   }
//
//   Future<void> updateProfile({String? firstName, String? lastName, String? phone, String? dob}) async {
//     setLoading(true);
//     try {
//       final res = await repo.updateProfile(firstName: firstName, lastName: lastName, phone: phone, dateOfBirth: dob);
//       setData(res);
//     } catch (e) {
//       setError(e.toString().replaceAll('Exception: ', ''));
//     }
//   }
//
//   Future<void> uploadProfileImage(dynamic filePath) async {
//     setLoading(true);
//     try {
//       final form = FormData.fromMap({
//         'profile_image': await MultipartFile.fromFile(filePath, filename: 'upload.jpg'),
//       });
//       final res = await repo.uploadProfileImage(form);
//       setData(res);
//     } catch (e) {
//       setError(e.toString().replaceAll('Exception: ', ''));
//     }
//   }
//
//   Future<void> logout() async {
//     setLoading(true);
//     try {
//       await repo.logout();
//       state = UIState(loading: false, error: null, data: null);
//       notifyListeners();
//     } catch (e) {
//       setError(e.toString().replaceAll('Exception: ', ''));
//     }
//   }
// }
//
//
//
//
// final authProvider = ChangeNotifierProvider<AuthProvider>((ref) =>AuthProvider());
//
//
// //this is my auth provider
// import 'package:api_task_weekend/framework/repository/auth/model/auth_model.dart';
// import 'package:dio/dio.dart';
//
//
// abstract class AuthContract {
//   Future<Empty> register({
//     required String name,
//     required String email,
//     required String password,
//     required String phone,
//   });
//
//   Future<Empty> login({
//     required String email,
//     required String password,
//   });
//
//   Future<Empty> getProfile();
//
//   Future<Empty> updateProfile({
//     String? firstName,
//     String? lastName,
//     String? phone,
//     String? dateOfBirth,
//   });
//
//   Future<Empty> uploadProfileImage(FormData formData);
//
//   Future<Empty> logout();
// }
// //this is auth contract
//
// // To parse this JSON data, do
// //
// //     final empty = emptyFromJson(jsonString);
//
// import 'dart:convert';
//
// Empty emptyFromJson(String str) => Empty.fromJson(json.decode(str));
//
// String emptyToJson(Empty data) => json.encode(data.toJson());
//
// class Empty {
//   bool? success;
//   String? message;
//   Data? data;
//   String? timestamp;
//
//   Empty({
//     this.success,
//     this.message,
//     this.data,
//     this.timestamp,
//   });
//
//   factory Empty.fromJson(Map<String, dynamic> json) => Empty(
//     success: json["success"],
//     message: json["message"],
//     data: json["data"] == null ? null : Data.fromJson(json["data"]),
//     timestamp: json["timestamp"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": data?.toJson(),
//     "timestamp": timestamp,
//   };
// }
//
// class Data {
//   String? message;
//   User? user;
//   Tokens? tokens;
//
//   Data({
//     this.message,
//     this.user,
//     this.tokens,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//     message: json["message"],
//     user: json["user"] == null ? null : User.fromJson(json["user"]),
//     tokens: json["tokens"] == null ? null : Tokens.fromJson(json["tokens"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "message": message,
//     "user": user?.toJson(),
//     "tokens": tokens?.toJson(),
//   };
// }
//
// class Tokens {
//   String? accessToken;
//   String? refreshToken;
//   String? tokenType;
//   String? expiresIn;
//
//   Tokens({
//     this.accessToken,
//     this.refreshToken,
//     this.tokenType,
//     this.expiresIn,
//   });
//
//   factory Tokens.fromJson(Map<String, dynamic> json) => Tokens(
//     accessToken: json["access_token"],
//     refreshToken: json["refresh_token"],
//     tokenType: json["token_type"],
//     expiresIn: json["expires_in"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "access_token": accessToken,
//     "refresh_token": refreshToken,
//     "token_type": tokenType,
//     "expires_in": expiresIn,
//   };
// }
//
// class User {
//   int? id;
//   String? username;
//   String? email;
//   String? firstName;
//   String? lastName;
//   String? phone;
//   String? dateOfBirth;
//   dynamic profileImage;
//   int? isActive;
//   int? isVerified;
//   String? lastLogin;
//   String? createdAt;
//   String? updatedAt;
//
//   User({
//     this.id,
//     this.username,
//     this.email,
//     this.firstName,
//     this.lastName,
//     this.phone,
//     this.dateOfBirth,
//     this.profileImage,
//     this.isActive,
//     this.isVerified,
//     this.lastLogin,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory User.fromJson(Map<String, dynamic> json) => User(
//     id: json["id"],
//     username: json["username"],
//     email: json["email"],
//     firstName: json["first_name"],
//     lastName: json["last_name"],
//     phone: json["phone"],
//     dateOfBirth: json["date_of_birth"],
//     profileImage: json["profile_image"],
//     isActive: json["is_active"],
//     isVerified: json["is_verified"],
//     lastLogin: json["last_login"],
//     createdAt: json["created_at"],
//     updatedAt: json["updated_at"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "username": username,
//     "email": email,
//     "first_name": firstName,
//     "last_name": lastName,
//     "phone": phone,
//     "date_of_birth": dateOfBirth,
//     "profile_image": profileImage,
//     "is_active": isActive,
//     "is_verified": isVerified,
//     "last_login": lastLogin,
//     "created_at": createdAt,
//     "updated_at": updatedAt,
//   };
// }
// //this is my auth model
//
// import 'package:api_task_weekend/framework/network/dio_client.dart';
// import 'package:api_task_weekend/framework/repository/auth/contract/auth_contract.dart';
// import 'package:api_task_weekend/framework/repository/auth/model/auth_model.dart';
// import 'package:api_task_weekend/ui/utils/hive_helpers.dart';
// import 'package:dio/dio.dart';
//
//
// class AuthRepository implements AuthContract {
//   final Dio _dio = DioClient.dio();
//
//   @override
//   Future<Empty> register({
//     required String name,
//     required String email,
//     required String password,
//     required String phone,
//   }) async {
//     final data = {
//       'username': name,
//       'email': email,
//       'password': password,
//       'phone': phone,
//     };
//     try {
//       final resp = await _dio.post('/auth/register', data: data);
//       final model = Empty.fromJson(Map<String, dynamic>.from(resp.data));
//
//
//       final token = model.data?.tokens?.accessToken;
//       final refresh = model.data?.tokens?.refreshToken;
//
//
//       if (token != null) await HiveHelper.saveAccessToken(token);
//       if (refresh != null) await HiveHelper.saveRefreshToken(refresh);
//       return model;
//     } catch (e) {
//       final message = _extractMessage(e);
//       throw Exception(message);
//     }
//   }
//
//   @override
//   Future<Empty> login({required String email, required String password}) async {
//     try {
//       final resp = await _dio.post("http://192.168.1.113:3000/api/auth/login", data: {
//         'email': email,
//         'password': password,
//       });
//       final model = Empty.fromJson(Map<String, dynamic>.from(resp.data));
//       final token = model.data?.tokens?.accessToken;
//       final refresh = model.data?.tokens?.refreshToken;
//
//       print("token............................$token");
//
//
//
//
//
//       if (token != null) await HiveHelper.saveAccessToken(token);
//       if (refresh != null) await HiveHelper.saveRefreshToken(refresh);
//       return model;
//     }  catch (e) {
//       final message = _extractMessage(e);
//       throw Exception(message);
//     }
//   }
//
//   @override
//   Future<Empty> getProfile() async {
//     try {
//       final resp = await _dio.get('http://192.168.1.113:3000/auth/profile');
//       return Empty.fromJson(Map<String, dynamic>.from(resp.data));
//     } catch (e) {
//       throw Exception(_extractMessage(e));
//     }
//   }
//
//   @override
//   Future<Empty> updateProfile({
//     String? firstName,
//     String? lastName,
//     String? phone,
//     String? dateOfBirth,
//   }) async {
//     final body = {
//       if (firstName != null) 'first_name': firstName,
//       if (lastName != null) 'last_name': lastName,
//       if (phone != null) 'phone': phone,
//       if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
//     };
//     try {
//       final resp = await _dio.put('http://192.168.1.113:3000/auth/profile', data: body);
//       return Empty.fromJson(Map<String, dynamic>.from(resp.data));
//     } catch (e) {
//       throw Exception(_extractMessage(e));
//     }
//   }
//
//   @override
//   Future<Empty> uploadProfileImage(FormData formData) async {
//     try {
//       final resp = await _dio.post('http://192.168.1.113:3000/auth/profile/upload', data: formData);
//       return Empty.fromJson(Map<String, dynamic>.from(resp.data));
//     } catch (e) {
//       throw Exception(_extractMessage(e));
//     }
//   }
//
//   @override
//   Future<Empty> logout() async {
//     try {
//       final resp = await _dio.post('http://192.168.1.113:3000/auth/logout');
//       await HiveHelper.clearTokens();
//       return Empty.fromJson(Map<String, dynamic>.from(resp.data));
//     }  catch (e) {
//
//       throw Exception(_extractMessage(e));
//
//     }
//   }
//
//   String? _extractMessage(e) {
//     try {
//       final data = e.response?.data;
//       if (data is Map && data.containsKey('message')) {
//         return data['message'].toString();
//       } else if (data is Map && data.containsKey('errors')) {
//         return data['errors'].toString();
//       } else {
//         return e.message;
//       }
//     } catch (_) {
//       return e.message;
//     }
//   }
// }
// //this is my auth repository
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:api_task_weekend/framework/provider/auth_provider.dart';
// import 'package:api_task_weekend/ui/home_screen.dart';
// import 'package:api_task_weekend/ui/registration_screen.dart';
//
// class LoginScreen extends ConsumerStatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   ConsumerState<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends ConsumerState<LoginScreen> {
//   final formKey = GlobalKey<FormState>();
//   final emailController = TextEditingController();
//   final passController = TextEditingController();
//
//   @override
//   void dispose() {
//     emailController.dispose();
//     passController.dispose();
//     super.dispose();
//   }
//
//   String? validateUsername(String? value) {
//     if (value == null || value.isEmpty) return 'Username required';
//     final regex = RegExp(r'^[a-zA-Z0-9_]{3,}$');
//     if (!regex.hasMatch(value)) return 'Invalid username';
//     return null;
//   }
//
//   String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) return 'Password required';
//     if (value.length < 6) return 'Min 6 chars';
//     return null;
//   }
//
//   Future<void> submit() async {
//     if (!formKey.currentState!.validate()) return;
//
//     final auth = ref.read(authProvider.notifier);
//     await auth.login(
//       email: emailController.text.trim(),
//       password: passController.text.trim(),
//     );
//
//     final state = ref.read(authProvider).state;
//
//     if (state.error != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(state.error!)),
//       );
//     } else if (state.data != null) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => HomeScreen()),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Login failedd  Please try again.")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(authProvider).state;
//
//     return Scaffold(
//       appBar: AppBar(title: Text("Login"), centerTitle: true),
//       body: Form(
//         key: formKey,
//         child: ListView(
//           padding: EdgeInsets.all(15),
//           children: [
//             TextFormField(
//               controller: emailController,
//               validator: validateUsername,
//               decoration: InputDecoration(labelText: "Username"),
//             ),
//             TextFormField(
//               controller: passController,
//               validator: validatePassword,
//               obscureText: true,
//               decoration: InputDecoration(labelText: "Password"),
//             ),
//             SizedBox(height: 20),
//             state.loading
//                 ? Center(child: CircularProgressIndicator())
//                 : ElevatedButton(
//               onPressed: submit,
//               child: Text("Login"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => RegistrationScreen()),
//                 );
//               },
//               child: Text("No account? Register"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// //this is my login screen and i want fixing the validation failed error when i tab on login it navigate to the homescreen simple uisng navigator.push
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:api_task_weekend/framework/provider/auth_provider.dart';
// import 'package:api_task_weekend/ui/home_screen.dart';
// import 'login_screen.dart';
//
// class RegistrationScreen extends ConsumerStatefulWidget {
//   @override
//   RegistrationScreenState createState() => RegistrationScreenState();
// }
//
// class RegistrationScreenState extends ConsumerState<RegistrationScreen> {
//   final formKey = GlobalKey<FormState>();
//
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();
//   final phoneController = TextEditingController();
//
//   String? validateName(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Name required';
//     if (v.length < 2) return 'Too short';
//     return null;
//   }
//
//   String? validateEmail(String? v) {
//     if (v == null || v.isEmpty) return 'Email required';
//     final re = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     if (!re.hasMatch(v)) return 'Invalid email';
//     return null;
//   }
//
//   String? validatePassword(String? v) {
//     if (v == null || v.isEmpty) return 'Password required';
//     if (v.length < 6) return 'Min 6 chars';
//     return null;
//   }
//
//   String? validateConfirmPassword(String? v) {
//     if (v == null || v.isEmpty) return 'Confirm password required';
//     if (v != passwordController.text) return 'Passwords do not match';
//     return null;
//   }
//
//   String? validatePhone(String? v) {
//     if (v == null || v.isEmpty) return 'Phone required';
//     if (v.length < 7) return 'Invalid phone';
//     return null;
//   }
//
//   void submit() async {
//     if (!formKey.currentState!.validate()) return;
//
//     final auth = ref.read(authProvider);
//
//     await auth.register(
//       name: nameController.text.trim(),
//       email: emailController.text.trim(),
//       password: passwordController.text.trim(),
//       phone: phoneController.text.trim(),
//     );
//
//     if (auth.state.error != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(auth.state.error!)),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => HomeScreen()),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final auth = ref.watch(authProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: Text("Register"), centerTitle: true),
//       body: Form(
//         key: formKey,
//         child: ListView(
//           padding: EdgeInsets.all(16),
//           children: [
//
//             TextFormField(
//
//               controller: nameController,
//               validator: validateName,
//               decoration: InputDecoration(labelText: "Name"),
//             ),
//             TextFormField(
//               controller: emailController,
//               validator: validateEmail,
//               decoration: InputDecoration(labelText: "Email"),
//             ),
//             TextFormField(
//               controller: passwordController,
//               validator: validatePassword,
//               obscureText: true,
//               decoration: InputDecoration(labelText: "Password"),
//             ),
//             TextFormField(
//               controller: confirmPasswordController,
//               validator: validateConfirmPassword,
//               obscureText: true,
//               decoration: InputDecoration(labelText: "Confirm Password"),
//             ),
//             TextFormField(
//               controller: phoneController,
//               validator: validatePhone,
//               decoration: InputDecoration(labelText: "Phone"),
//               keyboardType: TextInputType.phone,
//             ),
//             SizedBox(height: 20),
//             auth.state.loading
//                 ? Center(child: CircularProgressIndicator())
//                 : ElevatedButton(
//               onPressed: submit,
//               child: Text("Register"),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => LoginScreen()),
//               ),
//               child: Text("Already have an account? Login"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// // this is my registration screen i want fixing the issue of route not found error simple when i tab on the register button it navigate to the homescreen and also saving or register  the tokens in only fix this issues don't change the code logic
// //simply using riverpod changenotifier provider  dio interceptors
//
//
// And give all screens full