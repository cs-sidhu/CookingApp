import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/recipes_model_api.dart';

class AchievementView extends StatefulWidget {
  const AchievementView({super.key});

  @override
  _AchievementViewState createState() => _AchievementViewState();
}

class _AchievementViewState extends State<AchievementView> {
  final List<Map<String, dynamic>> staticBadges = [
    {"icon": Icons.dinner_dining, "label": "First Meal!"},
    {"icon": Icons.thumb_up, "label": "10 Likes"},
    {"icon": Icons.cake_outlined, "label": "Dessert Master"},
    {"icon": Icons.whatshot, "label": "Hot Streak"},
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //"clear" once its viewed 
    final model = Provider.of<RecipeModel>(context, listen: false);
    if (model.fiveFavsNew) {
      WidgetsBinding.instance.addPostFrameCallback((_){
         model.achievementViewed();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipeModel = Provider.of<RecipeModel>(context);
    final bool isNew = recipeModel.fiveFavsNew;

    // new  badge at top if unlocked
    final List<Map<String, dynamic>> allBadges = [
      if (recipeModel.fiveFavsUnlocked)
        {
          "icon": Icons.favorite,
          "label": "5 Favorites Added",
          "isNew": isNew,
        },
      ...staticBadges.map((badge) => {
            "icon": badge["icon"],
            "label": badge["label"],
            "isNew": false,
          }),
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.emoji_events,
                    color: Color.fromARGB(255, 139, 42, 12), size: 30),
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
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListView(
                  children: allBadges.map((badge) {
                    return Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 700),
                          decoration: BoxDecoration(
                            color: badge['isNew'] ? Colors.green : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: Icon(
                              badge['icon'],
                              color: badge['isNew'] ? Colors.green : Colors.brown,
                            ),
                            title: Text(
                              badge['label'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: badge['isNew'] ? Colors.green : Colors.black,
                              ),
                            ),
                          ),
                        ),
                        const Divider(thickness: 1, color: Colors.brown),
                      ],
                    );

                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
