import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';


class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  _SettingsViewState createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notificationsEnabled = true;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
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
              padding: const EdgeInsets.all(5),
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const UserLoginPage()),
                      );
                    },
                  ),
                  const Divider(thickness: 1, color: Colors.brown),
                  ListTile(
                    leading: const Icon(Icons.settings, color: Colors.brown),
                    title: const Text("General Settings", style: TextStyle(fontWeight: FontWeight.bold)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GeneralSettingsPage()),
                      );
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AboutPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserLoginPage extends StatefulWidget {
  const UserLoginPage({super.key});

  @override
  _UserLoginPageState createState() => _UserLoginPageState();
}
class _UserLoginPageState extends State<UserLoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Login"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 30.0, left: 16.0, right: 16.0),
        child: Align(
        alignment: Alignment.topLeft,
          child: Container(
            padding: const EdgeInsets.only(top: 1.0, left: 16.0, right: 16.0),
            decoration: BoxDecoration(
              color: Colors.orange[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(labelText: "Username", labelStyle: TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: "Phone Number", labelStyle: TextStyle(fontWeight: FontWeight.bold)),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: "Email Address", labelStyle: TextStyle(fontWeight: FontWeight.bold) ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 139, 42, 12),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("User information saved!")),
                    );
                  },
                  child: const Text("Save"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GeneralSettingsPage extends StatefulWidget {
  const GeneralSettingsPage({super.key});

  @override
  _GeneralSettingsPageState createState() => _GeneralSettingsPageState();
}

class _GeneralSettingsPageState extends State<GeneralSettingsPage> {
  double brightness = 1.0;
  TextEditingController feedbackController = TextEditingController();
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    String currentDate = "${DateTime.now().toLocal()}".split(' ')[0]; 

    return Scaffold(
      appBar: AppBar(
        title: const Text("General Settings"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.access_time, color: Colors.brown),
                    title: Text("Date: $currentDate",  style: TextStyle(fontWeight: FontWeight.bold)), 
                    subtitle: Text(
                      selectedTime != null
                          ? "Selected Time: ${selectedTime!.format(context)}"
                          : "No time selected",
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.timer, color: Colors.brown),
                      onPressed: () async {
                        TimeOfDay? picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (picked != null) {
                          setState(() {
                            selectedTime = picked;
                          });
                        }
                      },
                    ),
                  ),
                  const Divider(thickness: 1, color: Colors.brown),
                  ListTile(
                    leading: const Icon(Icons.brightness_6, color: Colors.brown),
                    title: const Text("Brightness",  style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Slider(
                      value: brightness,
                      onChanged: (value) {
                        setState(() {
                          brightness = value;
                        });
                        Brightness screenBrightness = value > 0.5 ? Brightness.light : Brightness.dark;
                        WidgetsBinding.instance!.window.platformBrightness == screenBrightness;
                      },
                      min: 0.0,
                      max: 1.0,
                    ),
                  ),
                  const Divider(thickness: 1, color: Colors.brown),
                  ListTile(
                    leading: const Icon(Icons.feedback, color: Colors.brown),
                    title: TextField(
                      controller: feedbackController,
                      decoration: const InputDecoration(labelText: "Leave your feedback",  labelStyle: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.send, color: Colors.brown),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Feedback submitted: ${feedbackController.text}")),
                        );
                        feedbackController.clear();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "About This App",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text("🍽️ Discover a variety of delicious recipes.", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text("🛒 View ingredient lists to make cooking easier.", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text("📸 Share your own recipes with the community.", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text("⭐ Rate and review recipes from other users.", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
