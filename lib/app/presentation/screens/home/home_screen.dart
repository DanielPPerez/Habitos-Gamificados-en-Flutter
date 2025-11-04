import 'package:flutter/material.dart';
import 'package:flutter_remix/flutter_remix.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  final Widget child;
  const HomeScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(FlutterRemix.sword_line),
            activeIcon: Icon(FlutterRemix.sword_fill),
            label: 'Hábitos',
          ),
          BottomNavigationBarItem(
            icon: Icon(FlutterRemix.copper_diamond_line),
            activeIcon: Icon(FlutterRemix.copper_diamond_fill),
            label: 'Recompensas',
          ),
          BottomNavigationBarItem(
            icon: Icon(FlutterRemix.user_3_line),
            activeIcon: Icon(FlutterRemix.user_3_fill),
            label: 'Personaje',
          ),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/rewards')) {
      return 1;
    }
    if (location.startsWith('/character')) {
      return 2;
    }
    return 0; // Por defecto es Hábitos
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/habits');
        break;
      case 1:
        context.go('/rewards');
        break;
      case 2:
        context.go('/character');
        break;
    }
  }
}