import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/achievement_view.dart';

// Lloyd

class CreationsView extends StatefulWidget {
  const CreationsView({super.key});

  @override
  _CreationsViewState createState() => _CreationsViewState();
}

class _CreationsViewState extends State<CreationsView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Friends'),
            Tab(text: 'My Creations'),
            Tab(text: 'My Creations'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              FriendsCreationsTab(),
              MyCreationsTab(),
              AchievementView(),
            ],
          ),
        ),
      ],
    );
  }
}

class FriendsCreationsTab extends StatefulWidget {
  const FriendsCreationsTab({super.key});

  @override
  _FriendsCreationsTabState createState() => _FriendsCreationsTabState();
}

class _FriendsCreationsTabState extends State<FriendsCreationsTab> {
  final List<Map<String, dynamic>> friendsCreations = [
    {'user': 'Alice', 'icon': Icons.person, 'description': 'Alice’s Vegan Salad'},
    {'user': 'Bob', 'icon': Icons.person, 'description': 'Bob’s Spaghetti'},
    {'user': 'Charlie', 'icon': Icons.person, 'description': 'Charlie’s Chocolate Cake'},
  ];
  
  final List<String> friends = ["Alice", "Bob", "Charlie"];
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredCreations = friendsCreations
        .where((creation) => creation['user'].toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
        return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              labelText: 'Search Friends',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filteredCreations.length,
            itemBuilder: (context, index) {
              final creation = filteredCreations[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: Icon(creation['icon'], size: 40, color: Colors.deepOrangeAccent),
                  title: Text(
                    "${creation['user']} - ${creation['description']}",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  trailing: TextButton(
                    onPressed: () {
                    },
                    child: const Text("Rate"),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class MyCreationsTab extends StatelessWidget {
  final List<Map<String, dynamic>> myCreations = [
    {'image': 'images/enchilada.jpg', 'description': 'Enchilada'},
    {'image': 'images/pancakes.jpg', 'description': 'Fluffy Pancakes'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: () {
              // // Implement the interaction with detail view here 
              // Navigator.push(
              // context,
              // MaterialPageRoute(
              //   builder: (context) => RecipeDetailsView(
              //     name: recipe.name,
              //     img: recipe.image, 
              //     instructions_list: recipe.recipe,
              //     grocery_list: recipe.grocery

              //   ),
            },
            child: const Text("Add New Creation"),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: myCreations.length,
            itemBuilder: (context, index) {
              final creation = myCreations[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Image.asset(creation['image'], height: 200, width: double.infinity, fit: BoxFit.cover),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        creation['description'],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
