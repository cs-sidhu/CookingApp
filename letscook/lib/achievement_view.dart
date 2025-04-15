import 'package:flutter/material.dart';

class AchievementView extends StatefulWidget {
  const AchievementView({super.key});

  @override
  _AchievementViewState createState() => _AchievementViewState();
}

class _AchievementViewState extends State<AchievementView> {
  final List<Map<String, dynamic>> badges = [
    {"icon": Icons.dinner_dining, "label": "First Meal!"},
    {"icon": Icons.thumb_up, "label": "10 Likes"},
    {"icon": Icons.cake_outlined, "label": "Dessert Master"},
    {"icon": Icons.whatshot, "label": "Hot Streak"},
  ];

  @override
  Widget build(BuildContext context) {

    final reversedBadges = badges.reversed.toList();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.emoji_events, color: Color.fromARGB(255, 139, 42, 12), size: 30),
                SizedBox(width: 10),
                Text(
                  "Achievements",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 139, 42, 12),
                  ),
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
                  ...reversedBadges.map((badge) => Column(
                    children: [
                      ListTile(
                        leading: Icon(badge['icon'], color: Colors.brown),
                        title: Text(
                          badge['label'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Divider(thickness: 1, color: Colors.brown),
                    ],
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}