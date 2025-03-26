import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// Mahi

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
        ],
      ),
    );
  }
}