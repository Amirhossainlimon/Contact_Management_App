import 'package:flutter/material.dart';
import 'main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: themeNotifier,
        builder: (context, currentMode, _) {
          bool isDarkMode = currentMode == ThemeMode.dark;

          return ListView(
            children: [
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.palette_outlined),
                title: const Text("Theme", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(isDarkMode ? "Dark" : "Light"),
              ),
              ListTile(
                leading: const Icon(Icons.brightness_6_outlined),
                title: const Text("Change Theme", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text("Light / Dark"),
                trailing: Switch(
                  value: isDarkMode,
                  activeColor: Colors.indigo,
                  onChanged: (value) {
                    themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                  },
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text("About App", style: TextStyle(fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: "Contact Management",
                    applicationVersion: "1.0.0",
                    applicationLegalese: "© 2026 All Rights Reserved",
                  );
                },
              ),
              const Divider(),
              const ListTile(
                leading: Icon(Icons.access_time),
                title: Text("Version", style: TextStyle(fontWeight: FontWeight.bold)),
                trailing: Text("1.0.0", style: TextStyle(color: Colors.grey, fontSize: 16)),
              ),
            ],
          );
        },
      ),
    );
  }
}