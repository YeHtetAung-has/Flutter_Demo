import 'package:flutter/material.dart';
import 'package:go_route_app/router/route_name.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('This is the Home Screen'),
              ElevatedButton(
                onPressed: () {
                  //context.go('${RouterName.home}${RouterName.productDetail}');
                  context.push('${RouterName.home}${RouterName.productDetail}');
                },
                child: Text('Go to Product Detail'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
