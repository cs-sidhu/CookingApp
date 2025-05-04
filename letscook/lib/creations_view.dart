import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/achievement_view.dart';
import 'package:letscook/upload_creations_view.dart';
import 'package:letscook/recipes_model_api.dart';
import 'package:shared_preferences/shared_preferences.dart';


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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<RecipeModel>(context, listen: false).loadCreationsSP();
    });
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
            Tab(text: 'Achievement')
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: const [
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


class MyCreationsTab extends StatelessWidget {
  const MyCreationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<RecipeModel>(context);
    final myCreationsList = model.myCreationsList;
    return Column(
      children: [
        ElevatedButton(
          onPressed: () async {
            final newCreation = await Navigator.push(context, MaterialPageRoute(builder: (context) => const UploadCreationsView(),),);
            if (newCreation != null) {
              model.addANewCreation(newCreation);
              // if (newCreation['privacy'] == 'public') {
              //   model.addPublicCreation(newCreation);
              // }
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
                imageProvider = const AssetImage('images/strawberries_romanoff.jpg');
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

  const CreationDetailsView({super.key, required this.creation});

  @override
  Widget build(BuildContext context) {
    ImageProvider imageProvider = creation['image'] is String
        ? AssetImage(creation['image'])
        : const AssetImage('images/strawberries_romanoff.jpg');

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
  const FriendsCreationsTab({super.key});

  @override
  _FriendsCreationsTabState createState() => _FriendsCreationsTabState();
}

class _FriendsCreationsTabState extends State<FriendsCreationsTab> {
  List<Map<String, dynamic>> someFriends = [
    {'user': 'Alice', 'icon': Icons.person, 'name': 'Alice’s Vegan Salad', 'image': 'images/salad.jpg', 'rating': 3},
    {'user': 'Bob', 'icon': Icons.person, 'name': 'Bob’s Spaghetti', 'image': 'images/spaghetti.jpg', 'rating': 4},
    {'user': 'Charlie', 'icon': Icons.person, 'name': 'Charlie’s Chocolate Cake', 'image': 'images/cake.jpg', 'rating': 5},
  ];

  @override
  void initState() {
    super.initState();
    _loadRatings();
  }

  Future<void> _loadRatings() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      for (var i = 0; i < someFriends.length; i++) {
        someFriends[i]['rating'] =
          prefs.getInt('friend_rating_$i') ?? someFriends[i]['rating'];
      }
    });
  }

  void updateRating(int index, int rating) async{
    setState(() {
      someFriends[index]['rating'] = rating;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('friend_rating_$index', rating);
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<RecipeModel>(context);
    final friendsCreationsList = [...someFriends, ...model.publicCreations];
    return ListView.builder(
      itemCount: friendsCreationsList.length,
      itemBuilder: (context, index) {
        final creation = friendsCreationsList[index];
        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            // leading: Icon(creation['icon'], size: 40, color: Colors.deepOrangeAccent),
            leading: creation['icon'] != null ? Icon(creation['icon'], size: 40, color: Colors.deepOrangeAccent) : const Icon(Icons.person, size: 40, color: Colors.deepOrangeAccent),
            title: Text(
              creation['name'],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: List.generate(5, (starIndex) {
                return Icon(
                  Icons.star,
                  color: starIndex < (creation['rating'] ?? 0) ? Colors.orange : Colors.grey,
                  size: 20,
                );
              }),
            ),
            // subtitle: Text('By: ${creation['user'] ?? 'You (shared)'}'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              model.markAsTried(creation);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FriendsRecipeDetailsView(
                    creation: creation,
                    onRatingUpdate: (rating) {
                      if (index < someFriends.length) {
                        updateRating(index, rating);
                      } else {
                        final modell = Provider.of<RecipeModel>(context, listen: false);
                        final publicIndex = index - someFriends.length;
                        modell.updatePublicRating(modell.publicCreations[publicIndex], rating);
                      }
                    },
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

  const FriendsRecipeDetailsView({super.key, required this.creation, required this.onRatingUpdate});

  @override
  _FriendsRecipeDetailsViewState createState() => _FriendsRecipeDetailsViewState();
}

class _FriendsRecipeDetailsViewState extends State<FriendsRecipeDetailsView> {
  late int _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.creation['rating'] ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final imageKind = widget.creation['image'];
    final imageWid = imageKind is String ? Image.asset(imageKind, height: 250, fit: BoxFit.cover) : Image.asset('images/strawberries_romanoff.jpg', height: 250, fit: BoxFit.cover);
    return Scaffold(
      appBar: AppBar(title: Text(widget.creation['name'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            imageWid,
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
                      widget.creation['rating'] = _currentRating;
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
