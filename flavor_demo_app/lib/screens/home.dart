import 'package:flavor_demo_app/common/app_flovar.dart';
import 'package:flavor_demo_app/enums.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance; // Access the global config instance
    return Scaffold(
      appBar: AppBar(
        title: Text(config.appTitle),
        backgroundColor: config.flavor == AppFlavor.prod
            ? Colors.blue
            : config.flavor == AppFlavor.uat
            ? Colors.purple
            : Colors.orange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to the Home Screen!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Display the current flavor name (DEV, UAT, PROD)
            Text(
              'Environment: ${config.flavor.name.toUpperCase()}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Display the active API Base URL
            Text(
              'Connected to: ${config.apiBaseUrl}',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
