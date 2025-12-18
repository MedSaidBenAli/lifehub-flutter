import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parametres')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Notifications'),
            value: _notifications,
            onChanged: (value) {
              setState(() => _notifications = value);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text('Notifications ${value ? 'activees' : 'desactivees'}'),
                ),
              );
            },
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: SwitchListTile(
              key: ValueKey(_darkMode),
            title: const Text('Mode sombre (maquette)'),
              value: _darkMode,
              onChanged: (value) {
                setState(() => _darkMode = value);
              },
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('A propos'),
            subtitle: Text('Mini-projet Flutter LifeHub'),
          ),
        ],
      ),
    );
  }
}
