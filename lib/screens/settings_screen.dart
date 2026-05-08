import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Chọn Giao diện
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text('App Theme'),
            trailing: DropdownButton<ThemeMode>(
              value: settings.themeMode,
              onChanged: (ThemeMode? newMode) {
                if (newMode != null) settings.setThemeMode(newMode);
              },
              items: const [
                DropdownMenuItem(value: ThemeMode.system, child: Text('System Default')),
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light Mode')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark Mode')),
              ],
            ),
          ),
          const Divider(),
          // Bật tắt chế độ DEG/RAD
          SwitchListTile(
            secondary: const Icon(Icons.architecture),
            title: const Text('Angle Mode'),
            subtitle: Text(settings.isDegree ? 'Degrees (DEG)' : 'Radians (RAD)'),
            value: settings.isDegree,
            onChanged: (bool value) {
              settings.toggleAngleMode(value);
            },
          ),
        ],
      ),
    );
  }
}