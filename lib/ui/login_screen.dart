import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:api_task_weekend/framework/provider/auth_provider.dart';
import 'package:api_task_weekend/ui/home_screen.dart';
import 'package:api_task_weekend/ui/registration_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) return 'Username required';
    final regex = RegExp(r'^[a-zA-Z0-9_]{3,}$');
    if (!regex.hasMatch(value)) return 'Invalid username';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 6) return 'Min 6 chars';
    return null;
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    final auth = ref.read(authProvider);
    await auth.login(
      email: emailController.text.trim(),
      password: passController.text.trim(),
    );

    if (auth.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error!)),
      );
    } else if (auth.data != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login failed. Please try again.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authProvider).state;

    return Scaffold(
      appBar: AppBar(title: Text("Login"), centerTitle: true),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.all(15),
          children: [
            TextFormField(
              controller: emailController,
              validator: validateUsername,
              decoration: InputDecoration(labelText: "Username"),
            ),
            TextFormField(
              controller: passController,
              validator: validatePassword,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            SizedBox(height: 20),
            state.loading
                ? Center(child: CircularProgressIndicator())
                : ElevatedButton(
              onPressed: submit,
              child: Text("Login"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegistrationScreen()),
                );
              },
              child: Text("No account? Register"),
            ),
          ],
        ),
      ),
    );
  }
}
