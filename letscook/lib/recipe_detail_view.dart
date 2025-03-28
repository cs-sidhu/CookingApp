import 'package:flutter/material.dart';

// Arsema 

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
    return Scaffold(
      appBar: AppBar(
        title: Text(
          name,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Center(
              child: Image.network(
                img,
                width: 300,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            
            const Text(
              "Grocery List",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

    
            Expanded(
              child: ListView.builder(
                itemCount: grocery_list.length,
                itemBuilder: (context, index) {
                  return CheckboxListTile(
                    title: Text(grocery_list[index]),
                    value: false,
                    onChanged: (bool? value) {},
                    controlAffinity: ListTileControlAffinity.leading,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            
            const Text(
              "Instructions",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            
            Expanded(
              child: ListView.builder(
                itemCount: instructions_list.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(fontSize: 16)),
                        Expanded(
                          child: Text(
                            instructions_list[index],
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
