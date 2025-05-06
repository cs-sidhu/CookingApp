import 'package:flutter/material.dart';
import 'dart:async';
import 'package:letscook/reminder_manager.dart';
import 'package:letscook/brightness_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';



class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  _SettingsViewState createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notificationsEnabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadReminderSetting();
    });
  }

  void _loadReminderSetting() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notificationsEnabled = prefs.getBool('notificationsEnabled') ?? false;
    });

    if (notificationsEnabled) {
      final result = prefs.getString('reminderInterval');
      if (result != null) {
        final reminder = ReminderManager.of(context);
        Duration? interval;

        switch (result) {
          case '10sec':
            interval = const Duration(seconds: 10);
            break;
          case 'minute':
            interval = const Duration(minutes: 1);
            break;
          case '15min':
            interval = const Duration(minutes: 15);
            break;
          case '30min':
            interval = const Duration(minutes: 30);
            break;
          case 'hour':
            interval = const Duration(hours: 1);
            break;
        }

        if (interval != null && reminder != null) {
          reminder.startReminder(interval: interval);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

            final settingsContent = _buildSettingsColumn();

            return isLandscape
                ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: settingsContent,
              ),
            )
                : settingsContent;
          },
        ),
      ),
    );
  }


  Widget _buildSettingsColumn() {
    return SingleChildScrollView(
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
              color: const Color.fromARGB(255, 219, 181, 125),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.brown),
                  title: const Text("User Information", style: TextStyle(fontWeight: FontWeight.bold)),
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
                  onChanged: (bool value) async {
                    setState(() {
                      notificationsEnabled = value;
                    });

                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('notificationsEnabled', value);

                    final reminder = ReminderManager.of(context);
                    if (value && reminder != null) {
                      _askReminderFrequency();
                    } else {
                      reminder?.stopReminder();
                    }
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
    );
  }


  Future<void> _askReminderFrequency() async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set Reminder Frequency'),
        content: const Text('How often would you like to get reminders?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, '10sec'),
            child: const Text('Every 10 Seconds (Test)'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'minute'),
            child: const Text('Every Minute'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, '15min'),
            child: const Text('Every 15 Minutes'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, '30min'),
            child: const Text('Every 30 Minutes'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'hour'),
            child: const Text('Every 1 Hour'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'cancel'),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );

    if (result == null || result == 'cancel') return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reminderInterval', result);

    final reminder = ReminderManager.of(context);
    if (reminder == null) return;

    Duration interval;
    switch (result) {
      case '10sec':
        interval = const Duration(seconds: 10);
        break;
      case 'minute':
        interval = const Duration(minutes: 1);
        break;
      case '15min':
        interval = const Duration(minutes: 15);
        break;
      case '30min':
        interval = const Duration(minutes: 30);
        break;
      case 'hour':
        interval = const Duration(hours: 1);
        break;
      default:
        interval = const Duration(minutes: 1);
    }

    reminder.startReminder(interval: interval);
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

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();



  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }


  Future<void> _loadUserInfo() async {
    //final prefs = await SharedPreferences.getInstance();
    _usernameController.text = await _secureStorage.read(key: 'username')?? '';
    _phoneController.text    = await _secureStorage.read(key: 'phone')?? '';
    _emailController.text    = await _secureStorage.read(key: 'email')?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Information"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

          Widget content = Padding(
            padding: const EdgeInsets.only(top: 30.0, left: 16.0, right: 16.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: Container(
                padding: const EdgeInsets.only(top: 1.0, left: 16.0, right: 16.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 219, 181, 125),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _usernameController,
                      decoration: const InputDecoration(
                        labelText: "Username",
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 71, 43, 33),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                        labelStyle: TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 71, 43, 33)),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: "Email Address",
                        labelStyle: TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 71, 43, 33)),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 139, 42, 12),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        //final prefs = await SharedPreferences.getInstance();
                        await _secureStorage.write(key: 'username', value: _usernameController.text);
                        await _secureStorage.write(key: 'phone', value: _phoneController.text);
                        await _secureStorage.write(key: 'email',value:  _emailController.text);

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
          );

          return isLandscape
              ? Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: content,
            ),
          )
              : content;
        },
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 219, 181, 125),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.access_time, color: Colors.brown),
                  title: Text("Date: $currentDate", style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    selectedTime != null
                        ? "Selected Time: ${selectedTime!.format(context)}"
                        : "No time selected",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.timer, color: Color.fromARGB(255, 70, 48, 40)),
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
                SwitchListTile(
                  title: Row(
                    children: const [
                      Icon(Icons.brightness_6, color: Colors.brown),
                      SizedBox(width: 10),
                      Text(
                        "Dark Mode",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  value: Provider.of<BrightnessProvider>(context).isDarkMode,
                  onChanged: (value) {
                    Provider.of<BrightnessProvider>(context, listen: false).toggleDarkMode(value);
                  },
                ),
                const Divider(thickness: 1, color: Colors.brown),
                ListTile(
                  leading: const Icon(Icons.feedback, color: Colors.brown),
                  title: TextField(
                    controller: feedbackController,
                    decoration: const InputDecoration(
                      labelText: "Leave your feedback",
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 71, 43, 33),
                      ),
                    ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 219, 181, 125),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  "App Features Overview",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 139, 42, 12),
                  ),
                ),
                SizedBox(height: 10),
                Text("🍽️ Discover a variety of delicious recipes.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("🛒 View ingredient lists to make cooking easier.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("📸 Share your own recipes with the community.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("⭐ Rate and review recipes from other users.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("🏆 Earn cooking achievement badges for milestones like trying new cuisines or making multiple meals.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("🧭 Track your cooking journey using a visual progress tracker.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("🎖️ Compete on leaderboards based on engagement and achievement progress.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Text("🔔 Customize cooking session reminder notifications.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}