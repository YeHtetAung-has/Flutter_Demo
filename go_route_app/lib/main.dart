import 'package:flutter/material.dart';

import 'package:go_route_app/router/router_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      title: 'Go Route App',
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}
