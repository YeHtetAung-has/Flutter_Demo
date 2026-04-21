import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RootScreen extends StatefulWidget {
  final StatefulNavigationShell shell;
  const RootScreen({super.key, required this.shell});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.shell,
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(
            icon: Icon(
              Icons.home,
              color: widget.shell.currentIndex == 0 ? Colors.blue : Colors.grey,
            ),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.shopping_cart,
              color: widget.shell.currentIndex == 1 ? Colors.blue : Colors.grey,
            ),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.favorite,
              color: widget.shell.currentIndex == 2 ? Colors.blue : Colors.grey,
            ),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.person,
              color: widget.shell.currentIndex == 3 ? Colors.blue : Colors.grey,
            ),
            label: 'Profile',
          ),
        ],
        selectedIndex: widget.shell.currentIndex,
        onDestinationSelected: (int index) {
          widget.shell.goBranch(
            index,
            initialLocation: index == widget.shell.currentIndex,
          );
        },
      ),
    );
  }
}
