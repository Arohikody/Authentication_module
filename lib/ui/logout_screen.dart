
import 'package:api_task_weekend/framework/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



import 'login_screen.dart';

class LogoutScreen extends ConsumerWidget {
  @override


  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authProvider);
    return IconButton(
      icon: Icon(Icons.logout),
      onPressed: () async {

        final confirm = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("Logout"),
            content: Text("Are you sure?"),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: Text("Cancel")),
              TextButton(onPressed: () => Navigator.pop(context, true), child: Text("Logout")),
            ],
          ),
        );
        if (confirm == true) {
          await auth.logout();
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => LoginScreen()), (r) => false);
        }
      },
    );
  }
}