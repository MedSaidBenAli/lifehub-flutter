import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_router.dart';
import '../state/auth_provider.dart' as local_auth;

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<local_auth.AuthProvider>().user;
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(user: user),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profil'),
              onTap: () => Navigator.pushNamed(context, AppRouter.profile),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Paramètres'),
              onTap: () => Navigator.pushNamed(context, AppRouter.settings),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Déconnexion'),
              onTap: () async {
                await context.read<local_auth.AuthProvider>().signOut();
                if (context.mounted) {
                  Navigator.of(context)
                    ..pop()
                    ..pushNamedAndRemoveUntil(
                      AppRouter.login,
                      (route) => false,
                    );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.user});

  final User? user;

  @override
  Widget build(BuildContext context) {
    return UserAccountsDrawerHeader(
      accountName: Text(user?.displayName ?? 'Utilisateur connecté'),
      accountEmail: Text(user?.email ?? 'non connecté'),
      currentAccountPicture: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Text(
          (user?.email ?? 'L').substring(0, 1).toUpperCase(),
          style: const TextStyle(fontSize: 26, color: Colors.white),
        ),
      ),
    );
  }
}
