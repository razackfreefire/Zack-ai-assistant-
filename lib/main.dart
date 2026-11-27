import 'package:flutter/material.dart';
import 'centres.dart';
import 'screens/centre_screen.dart';
import 'screens/creator_screen.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

void main() => runApp(const ZackApp());

class ZackApp extends StatelessWidget {
  const ZackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZACK AI Assistant',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  void _openCreator() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Container(
          decoration: const BoxDecoration(color: ZColors.midnight),
          child: const CreatorScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ZColors.navy, ZColors.midnight],
          ),
        ),
        child: IndexedStack(
          index: _index,
          children: [
            HomeScreen(onOpenTab: _go, onOpenCreator: _openCreator),
            for (var i = 0; i < centres.length; i++)
              CentreScreen(info: centres[i], showPearl: i == 1),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _go,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.storefront_rounded), label: 'Business'),
          NavigationDestination(
              icon: Icon(Icons.auto_awesome_rounded), label: 'Assistant'),
          NavigationDestination(
              icon: Icon(Icons.shield_rounded), label: 'Security'),
          NavigationDestination(
              icon: Icon(Icons.school_rounded), label: 'Learning'),
        ],
      ),
    );
  }
}
