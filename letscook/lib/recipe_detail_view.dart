import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class RecipeDetailsView extends StatelessWidget {
  final String name;
  final String img;
  final List<String> instructions_list;
  final List<String> grocery_list;

  const RecipeDetailsView({
    required this.name,
    required this.img,
    required this.instructions_list,
    required this.grocery_list,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
  }
}
