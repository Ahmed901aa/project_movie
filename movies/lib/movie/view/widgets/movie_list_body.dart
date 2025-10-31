import 'package:flutter/material.dart';
import 'movie_card.dart';

class MovieListBody extends StatelessWidget {
  final bool isGridView;
  final List<Map<String, dynamic>> movies;
  final void Function(Map<String, dynamic>) onTap;

  const MovieListBody({
    super.key,
    required this.isGridView,
    required this.movies,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return isGridView ? _buildGridView() : _buildListView();
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: Dismissible(
            key: ValueKey<int>(movie['id'] as int),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              color: Colors.green,
              child: const Icon(
                Icons.favorite,
                color: Colors.white,
              ),
            ),
            secondaryBackground: Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 20),
              color: Colors.blue,
              child: const Icon(
                Icons.bookmark_add,
                color: Colors.white,
              ),
            ),
            child: MovieCard(
              movie: movie,
              isListView: true,
              onTap: () => onTap(movie),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.6,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return MovieCard(
          movie: movie,
          isListView: false,
          onTap: () => onTap(movie),
        );
      },
    );
  }
}
