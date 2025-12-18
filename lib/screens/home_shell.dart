import 'package:flutter/material.dart';

import '../app_router.dart';
import '../widgets/app_drawer.dart';
import 'dashboard_screen.dart';
import 'explore_screen.dart';
import 'tasks_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late int _index = widget.initialIndex;

  final _screens = const [
    DashboardScreen(),
    ExploreScreen(),
    TasksScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(['Tableau de bord', 'Planning', 'Taches'][_index]),
      ),
      drawer: const AppDrawer(),
      body: IndexedStack(
        index: _index,
        children: _screens,
      ),
      floatingActionButton: _index == 2
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.pushNamed(context, AppRouter.addTask),
              label: const Text('Nouvelle tache'),
              icon: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (value) => setState(() => _index = value),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books_outlined),
            label: 'Planning',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle_outline),
            label: 'Taches',
          ),
        ],
      ),
    );
  }
}
