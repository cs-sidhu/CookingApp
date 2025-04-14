import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/creations_view.dart';
import 'package:letscook/favorites_list_view.dart';
import 'package:letscook/recipe_detail_view.dart';
import 'package:letscook/recipe_list_view.dart';
import 'package:letscook/recipes_model_api.dart';
import 'package:letscook/settings_view.dart';
import 'package:letscook/reminder_manager.dart';
import 'package:letscook/brightness_provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();



void main() {
  runApp(
    ReminderManager(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => RecipeModel()),
          ChangeNotifierProvider(create: (_) => BrightnessProvider()), 
        ],
        child: const MyApp(),
      ),
    ),
  );
}




class MyApp extends StatelessWidget {
  const MyApp({super.key});

@override
Widget build(BuildContext context) {
  final brightness = Provider.of<BrightnessProvider>(context).brightness;

  return MaterialApp(
    navigatorKey: navigatorKey,
    title: 'Flutter Demo',
    theme: ThemeData(
      brightness: brightness, 
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepOrangeAccent,
        brightness: brightness,
      ),
      useMaterial3: true,
    ),
    home: const MyHomePage(),
  );
}


}

class MyHomePage extends StatelessWidget {
  const MyHomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Center(child: Text("I'm COOKED Let's COOK!")),
          bottom: TabBar(tabs: [Icon(Icons.restaurant_menu, size: 35), Icon(Icons.dinner_dining, size: 35), Icon(Icons.favorite, size: 35), Icon(Icons.settings, size: 35)]),
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              RecipeListView(),
              CreationsView(),
              FavoritesListView(),
              SettingsView()
            ],
          ),
        ),
      ),
    );
  }
}
