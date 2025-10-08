import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:api_task_weekend/framework/provider/auth_provider.dart';
import 'package:api_task_weekend/ui/home_screen.dart';
import 'login_screen.dart';

class RegistrationScreen extends ConsumerStatefulWidget {
  @override
  RegistrationScreenState createState() => RegistrationScreenState();
}

class RegistrationScreenState extends ConsumerState<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();

  String? validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Name required';
    if (v.length < 2) return 'Too short';
    return null;
  }

  String? validateEmail(String? v) {
    if (v == null || v.isEmpty) return 'Email required';
    final re = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!re.hasMatch(v)) return 'Invalid email';
    return null;
  }

  String? validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Password required';
    if (v.length < 6) return 'Min 6 chars';
    return null;
  }

  String? validateConfirmPassword(String? v) {
    if (v == null || v.isEmpty) return 'Confirm password required';
    if (v != passwordController.text) return 'Passwords do not match';
    return null;
  }

  String? validatePhone(String? v) {
    if (v == null || v.isEmpty) return 'Phone required';
    if (v.length < 7) return 'Invalid phone';
    return null;
  }

  void submit() async {
    if (!formKey.currentState!.validate()) return;

    final authNotifier = ref.read(authProvider.notifier);
    await authNotifier.register(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      phone: phoneController.text.trim(),
    );

    final state = ref.read(authProvider).state;

    if (state.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.error!)),
      );
    } else if (state.data != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Register"), centerTitle: true),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: nameController,
              validator: validateName,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextFormField(
              controller: emailController,
              validator: validateEmail,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextFormField(
              controller: passwordController,
              validator: validatePassword,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            TextFormField(
              controller: confirmPasswordController,
              validator: validateConfirmPassword,
              obscureText: true,
              decoration: InputDecoration(labelText: "Confirm Password"),
            ),
            TextFormField(
              controller: phoneController,
              validator: validatePhone,
              decoration: InputDecoration(labelText: "Phone"),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 20),
            auth.state.loading
                ? Center(child: CircularProgressIndicator())
                : ElevatedButton(
              onPressed: submit,
              child: Text("Register"),
            ),
            TextButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              ),
              child: Text("Already have an account? Login"),
            ),
          ],
        ),
      ),
    );
  }
}
