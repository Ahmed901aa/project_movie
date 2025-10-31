import 'package:flutter/material.dart';
import '../widgets/movie_filter_bottom_sheet.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/movie_list_body.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  String _selectedFilter = 'All';
  String _selectedSort = 'Popularity';
  bool _isGridView = false;
  // Static configuration
  static const List<String> _filters = [
    'All',
    'Action',
    'Comedy',
    'Drama',
    'Horror',
    'Sci-Fi',
    'Romance',
    'Thriller',
  ];

  static const List<String> _sortOptions = [
    'Popularity',
    'Rating',
    'Release Date',
    'Title',
  ];

  // Sample movie data
  final List<Map<String, dynamic>> _movies = const [
    {
      'id': 1,
      'title': 'Spider-Man: No Way Home',
      'poster': 'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg',
      'rating': 8.4,
      'year': 2021,
      'genre': 'Action, Adventure',
      'duration': '148 min',
      'description': 'With Spider-Man\'s identity now revealed, Peter asks Doctor Strange for help.',
    },
    {
      'id': 2,
      'title': 'Dune',
      'poster': 'https://image.tmdb.org/t/p/w500/d5NXSklXo0qyIYkgV94XAgMIckC.jpg',
      'rating': 8.0,
      'year': 2021,
      'genre': 'Sci-Fi, Adventure',
      'duration': '155 min',
      'description': 'Paul Atreides, a brilliant and gifted young man born into a great destiny.',
    },
    {
      'id': 3,
      'title': 'The Batman',
      'poster': 'https://image.tmdb.org/t/p/w500/b0PlSFdDwbyK0cf5RxwDpaOJQvQ.jpg',
      'rating': 7.8,
      'year': 2022,
      'genre': 'Action, Crime',
      'duration': '176 min',
      'description': 'When a sadistic serial killer begins murdering key political figures in Gotham.',
    },
    {
      'id': 4,
      'title': 'Top Gun: Maverick',
      'poster': 'https://image.tmdb.org/t/p/w500/62HCnUTziyWcpDaBO2i1DX17ljH.jpg',
      'rating': 8.3,
      'year': 2022,
      'genre': 'Action, Drama',
      'duration': '131 min',
      'description': 'After thirty years, Maverick is still pushing the envelope as a top naval aviator.',
    },
    {
      'id': 5,
      'title': 'Black Widow',
      'poster': 'https://image.tmdb.org/t/p/w500/qAZ0pzat24kLdO3o8ejmbLxyOac.jpg',
      'rating': 6.7,
      'year': 2021,
      'genre': 'Action, Adventure',
      'duration': '134 min',
      'description': 'Natasha Romanoff confronts the darker parts of her ledger when a dangerous conspiracy.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        title: const Text(
          'Movies',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _toggleView,
            icon: Icon(
              _isGridView ? Icons.list : Icons.grid_view,
              color: Colors.white,
            ),
          ),
          IconButton(
            onPressed: () {
              _showFilterBottomSheet();
            },
            icon: const Icon(
              Icons.filter_list,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          FilterChipsBar(
            selectedFilter: _selectedFilter,
            filters: _filters,
            onFilterSelected: (filter) => setState(() => _selectedFilter = filter),
          ),
          const SizedBox(height: 16),
          // Movies list
          Expanded(
            child: MovieListBody(
              isGridView: _isGridView,
              movies: _movies,
              onTap: (movie) {
                // Navigate to movie details
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => MovieFilterBottomSheet(
        selectedFilter: _selectedFilter,
        selectedSort: _selectedSort,
        filters: _filters,
        sortOptions: _sortOptions,
        onFilterChanged: (filter) {
          setState(() {
            _selectedFilter = filter;
          });
        },
        onSortChanged: (sort) {
          setState(() {
            _selectedSort = sort;
          });
        },
      ),
    );
  }

  void _toggleView() {
    setState(() {
      _isGridView = !_isGridView;
    });
  }
}