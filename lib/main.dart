
import 'package:api_task_weekend/ui/login_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Hive.initFlutter();
  await Hive.openBox('authBox');

  runApp(ProviderScope(child: MyApp()));
}


class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
   debugShowCheckedModeBanner: false,

      home: LoginScreen(),
    );
  }
}