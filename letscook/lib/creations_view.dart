// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
import 'package:letscook/achievement_view.dart';

// // // Lloyd

// // class CreationsView extends StatefulWidget {
// //   const CreationsView({super.key});

// //   @override
// //   _CreationsViewState createState() => _CreationsViewState();
// // }

// // class _CreationsViewState extends State<CreationsView> with SingleTickerProviderStateMixin {
// //   late TabController _tabController;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
// //   }

// //   @override
// //   void dispose() {
// //     _tabController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         TabBar(
// //           controller: _tabController,
// //           tabs: const [
// //             Tab(text: 'Friends'),
// //             Tab(text: 'My Creations'),
// //             Tab(text: 'My Creations'),
// //           ],
// //         ),
// //         Expanded(
// //           child: TabBarView(
// //             controller: _tabController,
// //             children: [
// //               FriendsCreationsTab(),
// //               MyCreationsTab(),
// //               AchievementView(),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class FriendsCreationsTab extends StatefulWidget {
// //   const FriendsCreationsTab({super.key});

// //   @override
// //   _FriendsCreationsTabState createState() => _FriendsCreationsTabState();
// // }

// // class _FriendsCreationsTabState extends State<FriendsCreationsTab> {
// //   final List<Map<String, dynamic>> friendsCreations = [
// //     {'user': 'Alice', 'icon': Icons.person, 'description': 'Alice’s Vegan Salad'},
// //     {'user': 'Bob', 'icon': Icons.person, 'description': 'Bob’s Spaghetti'},
// //     {'user': 'Charlie', 'icon': Icons.person, 'description': 'Charlie’s Chocolate Cake'},
// //   ];
  
// //   final List<String> friends = ["Alice", "Bob", "Charlie"];
// //   String searchQuery = "";

// //   @override
// //   Widget build(BuildContext context) {
// //     List<Map<String, dynamic>> filteredCreations = friendsCreations
// //         .where((creation) => creation['user'].toLowerCase().contains(searchQuery.toLowerCase()))
// //         .toList();
// //         return Column(
// //       children: [
// //         Padding(
// //           padding: const EdgeInsets.all(8.0),
// //           child: TextField(
// //             decoration: InputDecoration(
// //               labelText: 'Search Friends',
// //               border: OutlineInputBorder(),
// //               prefixIcon: Icon(Icons.search),
// //             ),
// //             onChanged: (value) {
// //               setState(() {
// //                 searchQuery = value;
// //               });
// //             },
// //           ),
// //         ),
// //         Expanded(
// //           child: ListView.builder(
// //             itemCount: filteredCreations.length,
// //             itemBuilder: (context, index) {
// //               final creation = filteredCreations[index];
// //               return Card(
// //                 margin: const EdgeInsets.all(10),
// //                 child: ListTile(
// //                   leading: Icon(creation['icon'], size: 40, color: Colors.deepOrangeAccent),
// //                   title: Text(
// //                     "${creation['user']} - ${creation['description']}",
// //                     style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                   ),
// //                   trailing: TextButton(
// //                     onPressed: () {
// //                     },
// //                     child: const Text("Rate"),
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class MyCreationsTab extends StatelessWidget {
// //   final List<Map<String, dynamic>> myCreations = [
// //     {'image': 'images/enchilada.jpg', 'description': 'Enchilada'},
// //     {'image': 'images/pancakes.jpg', 'description': 'Fluffy Pancakes'},
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Padding(
// //           padding: const EdgeInsets.all(8.0),
// //           child: ElevatedButton(
// //             onPressed: () {
// //               // // Implement the interaction with detail view here 
// //               // Navigator.push(
// //               // context,
// //               // MaterialPageRoute(
// //               //   builder: (context) => RecipeDetailsView(
// //               //     name: recipe.name,
// //               //     img: recipe.image, 
// //               //     instructions_list: recipe.recipe,
// //               //     grocery_list: recipe.grocery

// //               //   ),
// //             },
// //             child: const Text("Add New Creation"),
// //           ),
// //         ),
// //         Expanded(
// //           child: ListView.builder(
// //             itemCount: myCreations.length,
// //             itemBuilder: (context, index) {
// //               final creation = myCreations[index];
// //               return Card(
// //                 margin: const EdgeInsets.all(10),
// //                 child: Column(
// //                   children: [
// //                     Image.asset(creation['image'], height: 200, width: double.infinity, fit: BoxFit.cover),
// //                     Padding(
// //                       padding: const EdgeInsets.all(10),
// //                       child: Text(
// //                         creation['description'],
// //                         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';

// class CreationsView extends StatefulWidget {
//   const CreationsView({super.key});

//   @override
//   _CreationsViewState createState() => _CreationsViewState();
// }

// class _CreationsViewState extends State<CreationsView>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         TabBar(
//           controller: _tabController,
//           tabs: const [
//             Tab(text: 'Friends'),
//             Tab(text: 'My Creations'),
//             Tab(text: 'Acheievements')
//           ],
//         ),
//         Expanded(
//           child: TabBarView(
//             controller: _tabController,
//             children: [
//               FriendsCreationsTab(),
//               MyCreationsTab(),
//               AchievementView(),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class FriendsCreationsTab extends StatelessWidget {
//   final List<Map<String, dynamic>> friendsCreations = [
//     {'user': 'Alice', 'icon': Icons.person, 'description': 'Alice’s Vegan Salad', 'rating': 4},
//     {'user': 'Bob', 'icon': Icons.person, 'description': 'Bob’s Spaghetti', 'rating': 5},
//     {'user': 'Charlie', 'icon': Icons.person, 'description': 'Charlie’s Chocolate Cake', 'rating': 3},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: friendsCreations.length,
//       itemBuilder: (context, index) {
//         final creation = friendsCreations[index];
//         return Card(
//           margin: const EdgeInsets.all(10),
//           child: ListTile(
//             leading: Icon(creation['icon'], size: 40, color: Colors.deepOrangeAccent),
//             title: Text(
//               creation['description'],
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Text('By: ${creation['user']}'),
//             trailing: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: List.generate(5, (starIndex) {
//                 return Icon(
//                   Icons.star,
//                   color: starIndex < creation['rating'] ? Colors.orange : Colors.grey,
//                 );
//               }),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// class MyCreationsTab extends StatelessWidget {
//   final List<Map<String, dynamic>> myCreations = [
//     {'image': 'images/enchilada.jpg', 'description': 'Enchilada', 'rating': 5},
//     {'image': 'images/pancakes.jpg', 'description': 'Fluffy Pancakes', 'rating': 4},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ElevatedButton(
//           onPressed: () {},
//           child: const Text("Add New Creation"),
//         ),
//         Expanded(
//           child: ListView.builder(
//             itemCount: myCreations.length,
//             itemBuilder: (context, index) {
//               final creation = myCreations[index];
//               return Card(
//                 margin: const EdgeInsets.all(10),
//                 child: Column(
//                   children: [
//                     Image.asset(creation['image'],
//                         height: 200, width: double.infinity, fit: BoxFit.cover),
//                     Padding(
//                       padding: const EdgeInsets.all(10),
//                       child: Text(
//                         creation['description'],
//                         style: const TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: List.generate(5, (starIndex) {
//                         return Icon(
//                           Icons.star,
//                           color:
//                               starIndex < creation['rating'] ? Colors.orange : Colors.grey,
//                         );
//                       }),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';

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
  final List<Map<String, dynamic>> myCreations = [
    {'image': 'images/enchilada.jpg', 'description': 'Enchilada'},
    {'image': 'images/pancakes.jpg', 'description': 'Fluffy Pancakes'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {},
          child: const Text("Add New Creation"),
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
                    Image.asset(creation['image'],
                        height: 200, width: double.infinity, fit: BoxFit.cover),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        creation['description'],
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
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

class FriendsCreationsTab extends StatefulWidget {
  @override
  _FriendsCreationsTabState createState() => _FriendsCreationsTabState();
}

class _FriendsCreationsTabState extends State<FriendsCreationsTab> {
  List<Map<String, dynamic>> friendsCreations = [
    {'user': 'Alice', 'icon': Icons.person, 'description': 'Alice’s Vegan Salad', 'image': 'images/salad.jpg', 'rating': 0},
    {'user': 'Bob', 'icon': Icons.person, 'description': 'Bob’s Spaghetti', 'image': 'images/spaghetti.jpg', 'rating': 0},
    {'user': 'Charlie', 'icon': Icons.person, 'description': 'Charlie’s Chocolate Cake', 'image': 'images/cake.jpg', 'rating': 0},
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
              creation['description'],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('By: ${creation['user']}'),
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
      appBar: AppBar(title: Text(widget.creation['description'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(widget.creation['image'], height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.creation['description'],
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
