import 'package:flutter/material.dart';

void main() {
  runApp(PetShopApp());
}

class PetShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Shop',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: HomeScreen(),
    );
  }
}

/* ---------------- HOME SCREEN ---------------- */

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {'title': 'Dogs', 'icon': '🐶'},
    {'title': 'Cats', 'icon': '🐱'},
    {'title': 'Birds', 'icon': '🐦'},
    {'title': 'Accessories', 'icon': '🦴'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pet Shop'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CategoryScreen(category: categories[index]['title']!),
                ),
              );
            },
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    categories[index]['icon']!,
                    style: TextStyle(fontSize: 50),
                  ),
                  SizedBox(height: 10),
                  Text(
                    categories[index]['title']!,
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/* ---------------- CATEGORY SCREEN ---------------- */

class CategoryScreen extends StatelessWidget {
  final String category;

  CategoryScreen({required this.category});

  final List<Map<String, String>> pets = [
    {
      'name': 'Golden Retriever',
      'category': 'Dogs',
      'description': 'Friendly and loyal dog'
    },
    {
      'name': 'Persian Cat',
      'category': 'Cats',
      'description': 'Cute and fluffy cat'
    },
    {
      'name': 'Parrot',
      'category': 'Birds',
      'description': 'Colorful talking bird'
    },
    {
      'name': 'Dog Collar',
      'category': 'Accessories',
      'description': 'Comfortable pet collar'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredPets =
        pets.where((pet) => pet['category'] == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: filteredPets.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(Icons.pets, color: Colors.teal),
              title: Text(filteredPets[index]['name']!),
              subtitle: Text(filteredPets[index]['description']!),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(
                      name: filteredPets[index]['name']!,
                      description: filteredPets[index]['description']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/* ---------------- DETAIL SCREEN ---------------- */

class DetailScreen extends StatelessWidget {
  final String name;
  final String description;

  DetailScreen({required this.name, required this.description});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                Icons.pets,
                size: 120,
                color: Colors.teal,
              ),
            ),
            SizedBox(height: 20),
            Text(
              name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              description,
              style: TextStyle(fontSize: 16),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Added to cart')),
                  );
                },
                child: Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
