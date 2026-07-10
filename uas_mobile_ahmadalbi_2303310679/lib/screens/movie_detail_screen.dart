import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: const Color(0xFFF7F7F7),
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: const Icon(Icons.arrow_back,
                    size: 18, color: Color(0xFF111111)),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: movie.posterURL != null &&
                      movie.posterURL!.isNotEmpty
                  ? Image.network(
                      movie.posterURL!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _imgPlaceholder(),
                    )
                  : _imgPlaceholder(),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    movie.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111111),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Meta row
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (movie.imdbRating != null)
                        _chip('★ ${movie.imdbRating!.toStringAsFixed(1)}'),
                      if (movie.runtime != null)
                        _chip('${movie.runtime} min'),
                      if (movie.releaseDate != null &&
                          movie.releaseDate!.isNotEmpty)
                        _chip(movie.releaseDate!),
                    ],
                  ),

                  // Genre
                  if (movie.genres != null && movie.genres!.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Text('Genre',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF999999),
                          letterSpacing: 0.8,
                        )),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: movie.genres!
                          .map((g) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                      color: const Color(0xFFEEEEEE)),
                                ),
                                child: Text(g,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF444444),
                                    )),
                              ))
                          .toList(),
                    ),
                  ],

                  // Sinopsis
                  if (movie.overview != null &&
                      movie.overview!.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Text('Sinopsis',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF999999),
                          letterSpacing: 0.8,
                        )),
                    const SizedBox(height: 8),
                    Text(
                      movie.overview!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF444444),
                        height: 1.65,
                      ),
                    ),
                  ],

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Text(text,
          style: const TextStyle(fontSize: 12, color: Color(0xFF666666))),
    );
  }

  Widget _imgPlaceholder() {
    return Container(color: const Color(0xFFEEEEEE));
  }
}
