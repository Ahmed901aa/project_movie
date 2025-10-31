import 'package:flutter/material.dart';
import 'widgets/category_card.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Action',
      'icon': Icons.flash_on,
      'color': Colors.red,
      'movieCount': 245,
      'description': 'High-octane adventures and thrilling sequences',
    },
    {
      'name': 'Comedy',
      'icon': Icons.sentiment_very_satisfied,
      'color': Colors.orange,
      'movieCount': 189,
      'description': 'Laugh-out-loud moments and hilarious stories',
    },
    {
      'name': 'Drama',
      'icon': Icons.theater_comedy,
      'color': Colors.blue,
      'movieCount': 156,
      'description': 'Emotional stories and character development',
    },
    {
      'name': 'Horror',
      'icon': Icons.psychology,
      'color': Colors.purple,
      'movieCount': 98,
      'description': 'Spine-chilling thrills and scary moments',
    },
    {
      'name': 'Sci-Fi',
      'icon': Icons.rocket_launch,
      'color': Colors.cyan,
      'movieCount': 134,
      'description': 'Futuristic worlds and scientific adventures',
    },
    {
      'name': 'Romance',
      'icon': Icons.favorite,
      'color': Colors.pink,
      'movieCount': 167,
      'description': 'Love stories and romantic relationships',
    },
    {
      'name': 'Thriller',
      'icon': Icons.psychology_outlined,
      'color': Colors.green,
      'movieCount': 112,
      'description': 'Suspenseful plots and edge-of-seat moments',
    },
    {
      'name': 'Animation',
      'icon': Icons.animation,
      'color': Colors.yellow,
      'movieCount': 89,
      'description': 'Animated adventures for all ages',
    },
    {
      'name': 'Documentary',
      'icon': Icons.movie,
      'color': Colors.brown,
      'movieCount': 76,
      'description': 'Real stories and educational content',
    },
    {
      'name': 'Fantasy',
      'icon': Icons.auto_awesome,
      'color': Colors.indigo,
      'movieCount': 93,
      'description': 'Magical worlds and fantastical creatures',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        title: const Text(
          'Categories',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Search categories
            },
            icon: const Icon(
              Icons.search,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.8,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _categories.length,
          itemBuilder: (context, index) {
            final category = _categories[index];
            return CategoryCard(
              category: category,
              onTap: () {
                // Navigate to category movies
                _navigateToCategoryMovies(category);
              },
            );
          },
        ),
      ),
    );
  }

  void _navigateToCategoryMovies(Map<String, dynamic> category) {
    // Navigate to movies in this category
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${category['name']} movies...'),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }
}