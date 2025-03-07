import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  _SettingsViewState createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notificationsEnabled = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.settings, color: Color.fromARGB(255, 139, 42, 12), size: 30),
              SizedBox(width: 10),
              Text(
                "Settings",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 139, 42, 12)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.orange[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.brown),
                  title: const Text("User Login", style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Navigate to login screen
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                ListTile(
                  leading: const Icon(Icons.settings, color: Colors.brown),
                  title: const Text("General Settings", style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Navigate to general settings screen
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                ListTile(
                  leading: const Icon(Icons.access_time, color: Colors.blueGrey),
                  title: const Text("Date & Time", style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Navigate to Date & Time settings
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                ListTile(
                  leading: const Icon(Icons.text_fields, color: Colors.purple),
                  title: const Text("Font Size", style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Navigate to Font Size settings
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                ListTile(
                  leading: const Icon(Icons.color_lens, color: Colors.green),
                  title: const Text("Theme Color", style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Navigate to Theme Color settings
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                SwitchListTile(
                  title: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Icon(Icons.notifications_active, color: Colors.brown),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Enable Cooking Session Reminders",
                          style: TextStyle(fontWeight: FontWeight.bold),
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                  value: notificationsEnabled,
                  onChanged: (bool value) {
                    setState(() {
                      notificationsEnabled = value;
                    });
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                SwitchListTile(
                  title: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Icon(Icons.dark_mode, color: Colors.black),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Enable Dark Mode",
                          style: TextStyle(fontWeight: FontWeight.bold),
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                  value: darkMode,
                  onChanged: (bool value) {
                    setState(() {
                      darkMode = value;
                    });
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                ListTile(
                  leading: const Icon(Icons.info, color: Colors.brown),
                  title: const Text("About", style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Navigate to about screen
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 139, 42, 12),
              foregroundColor: const Color.fromARGB(255, 249, 242, 242),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Settings Saved!")),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text("Save Settings"),
          ),
        ],
      ),
    );
  }
}