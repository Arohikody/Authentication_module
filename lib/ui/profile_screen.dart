import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../framework/provider/auth_provider.dart';
import 'logout_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  @override
  ProfileScreenState createState() => ProfileScreenState();
}

class ProfileScreenState extends ConsumerState<ProfileScreen> {
  final formKey = GlobalKey<FormState>();
  final firstController = TextEditingController();
  final lastController = TextEditingController();
  final phoneController = TextEditingController();

  final dobController = TextEditingController();


  String? validateName(String? v) => (v == null || v.isEmpty) ? 'Required' : null;
  String? validatePhone(String? v) => (v == null || v.length < 11) ? 'Invalid' : null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => loadProfile());
  }

  Future<void> loadProfile() async {
    final auth = ref.read(authProvider);

    final res = await auth.fetchProfile();
    if (res != null) {
      firstController.text = res.data?.user?.firstName ?? '';
      lastController.text = res.data?.user?.lastName ?? '';
      phoneController.text = res.data?.user?.phone ?? '';
      dobController.text = res.data?.user?.dateOfBirth ?? '';
    }
  }

  void update() async {
    if (!formKey.currentState!.validate()) return;
    final auth = ref.read(authProvider);
    await auth.updateProfile(
      firstName: firstController.text,
      lastName: lastController.text,
      phone: phoneController.text,
      dob: dobController.text,
    );

    final error = auth.error;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Profile updated")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Profile"),centerTitle: true, actions: [LogoutScreen()]),
      body: auth.loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: firstController,
                validator: validateName,
                decoration: InputDecoration(labelText: "First Name"),
              ),
              TextFormField(
                controller: lastController,
                validator: validateName,
                decoration: InputDecoration(labelText: "Last Name"),
              ),
              TextFormField(
                controller: phoneController,
                validator: validatePhone,
                decoration: InputDecoration(labelText: "Phone"),
              ),
              TextFormField(
                controller: dobController,
                decoration: InputDecoration(labelText: "DOB"),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: update, child: Text("Update")),
            ],
          ),
        ),
      ),
    );
  }
}
