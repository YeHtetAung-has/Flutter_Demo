import 'package:flavor_demo_app/common/app_flovar.dart';
import 'package:flavor_demo_app/screens/home.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  const AppFlovor = String.fromEnvironment('APP_FLAVOR', defaultValue: 'dev');

  AppConfig.configure(AppFlovor);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.instance.appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}
