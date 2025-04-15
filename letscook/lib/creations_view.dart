import 'package:flutter/material.dart';
import 'dart:io';
import 'package:letscook/achievement_view.dart';
import 'package:letscook/upload_creations_view.dart';

class CreationsView extends StatefulWidget {
  const CreationsView({super.key});

  @override
  _CreationsViewState createState() => _CreationsViewState();
}

class _CreationsViewState extends State<CreationsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> myCreationsList = [
    {'image': 'images/enchilada.jpg', 'name': 'Enchilada', 'description': 'A spicy and savory enchilada with delicious sauce.'},
    {'image': 'images/pancakes.jpg', 'name': 'Fluffy Pancakes', 'description': 'Light and fluffy pancakes perfect for breakfast.'},
  ];

  void addANewCreation(Map<String, dynamic> newCreation) {
    setState(() {
      myCreationsList.add(newCreation);
    });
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
            Tab(text: 'Achievement')
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              FriendsCreationsTab(),
              MyCreationsTab(
                myCreationsList: myCreationsList,
                whenAddingACreation: addANewCreation,
              ),
              AchievementView(),
            ],
          ),
        ),
      ],
    );
  }
}


class MyCreationsTab extends StatelessWidget {
  final List<Map<String, dynamic>> myCreationsList;
  final Function(Map<String, dynamic>) whenAddingACreation;

  MyCreationsTab({required this.myCreationsList, required this.whenAddingACreation});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () async {
            final newCreation = await Navigator.push(context, MaterialPageRoute(builder: (context) => const UploadCreationsView(),),);
            if (newCreation != null) {
              whenAddingACreation(newCreation);
            }
          },
          child: const Text("Add New Creation"),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: myCreationsList.length,
            itemBuilder: (context, index) {
              final creation = myCreationsList[index];
              ImageProvider imageProvider;
              if (creation['image'] is String) {
                imageProvider = AssetImage(creation['image']);
              } else {
                imageProvider = FileImage(creation['image']);
              }
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: imageProvider,
                    radius: 30,
                  ),
                  title: Text(
                    creation['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CreationDetailsView(creation: creation),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}



class CreationDetailsView extends StatelessWidget {
  final Map<String, dynamic> creation;

  CreationDetailsView({required this.creation});

  @override
  Widget build(BuildContext context) {
    ImageProvider imageProvider = creation['image'] is String
        ? AssetImage(creation['image'])
        : FileImage(creation['image']);

    return Scaffold(
      appBar: AppBar(title: Text(creation['name'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image(image: imageProvider, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                creation['name'],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                creation['description'],
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.justify,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FriendsCreationsTab extends StatefulWidget {
  @override
  _FriendsCreationsTabState createState() => _FriendsCreationsTabState();
}

class _FriendsCreationsTabState extends State<FriendsCreationsTab> {
  List<Map<String, dynamic>> friendsCreations = [
    {'user': 'Alice', 'icon': Icons.person, 'name': 'Alice’s Vegan Salad', 'image': 'images/salad.jpg', 'rating': 3},
    {'user': 'Bob', 'icon': Icons.person, 'name': 'Bob’s Spaghetti', 'image': 'images/spaghetti.jpg', 'rating': 4},
    {'user': 'Charlie', 'icon': Icons.person, 'name': 'Charlie’s Chocolate Cake', 'image': 'images/cake.jpg', 'rating': 5},
  ];

  void updateRating(int index, int rating) {
    setState(() {
      friendsCreations[index]['rating'] = rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: friendsCreations.length,
      itemBuilder: (context, index) {
        final creation = friendsCreations[index];
        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            leading: Icon(creation['icon'], size: 40, color: Colors.deepOrangeAccent),
            title: Text(
              creation['name'],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: List.generate(5, (starIndex) {
                return Icon(
                  Icons.star,
                  color: starIndex < creation['rating'] ? Colors.orange : Colors.grey,
                  size: 20,
                );
              }),
            ),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FriendsRecipeDetailsView(
                    creation: creation,
                    onRatingUpdate: (rating) => updateRating(index, rating),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class FriendsRecipeDetailsView extends StatefulWidget {
  final Map<String, dynamic> creation;
  final Function(int) onRatingUpdate;

  FriendsRecipeDetailsView({required this.creation, required this.onRatingUpdate});

  @override
  _FriendsRecipeDetailsViewState createState() => _FriendsRecipeDetailsViewState();
}

class _FriendsRecipeDetailsViewState extends State<FriendsRecipeDetailsView> {
  late int _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.creation['rating'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.creation['name'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(widget.creation['image'], height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.creation['name'],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (starIndex) {
                return IconButton(
                  icon: Icon(
                    Icons.star,
                    color: starIndex < _currentRating ? Colors.orange : Colors.grey,
                    size: 30,
                  ),
                  onPressed: () {
                    setState(() {
                      _currentRating = starIndex + 1;
                      widget.onRatingUpdate(_currentRating);
                    });
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
