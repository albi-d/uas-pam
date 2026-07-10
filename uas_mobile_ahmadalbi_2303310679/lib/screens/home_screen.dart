import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../providers/history_provider.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MovieService _movieService = MovieService();
  List<Movie> _featured = [];
  List<Movie> _topRated = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      final movies = await _movieService.fetchHorrorMovies();
      if (!mounted) return;
      final sorted = List<Movie>.from(movies)
        ..sort((a, b) => (b.imdbRating ?? 0).compareTo(a.imdbRating ?? 0));
      setState(() {
        _featured = movies.take(6).toList();
        _topRated = sorted.take(10).toList();
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() { _error = e.toString(); _isLoading = false; });
    }
  }

  void _onTap(Movie movie) {
    HistoryProvider().addMovie(movie);
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)));
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF7F7F7),
        body: Center(child: CircularProgressIndicator(
          strokeWidth: 2, color: Color(0xFF111111))),
      );
    }
    if (_error != null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Gagal memuat data',
                style: TextStyle(fontSize: 15, color: Color(0xFF333333))),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _load,
              child: const Text('Coba lagi',
                  style: TextStyle(color: Color(0xFF111111))),
            ),
          ]),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('FilmKu',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111111),
                            letterSpacing: -0.3,
                          )),
                      SizedBox(height: 2),
                      Text('Film horror pilihan',
                          style: TextStyle(
                              fontSize: 13, color: Color(0xFF999999))),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Section: Terbaru
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Text('Terbaru',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111111),
                  )),
            ),
          ),

          // Featured horizontal
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _featured.length,
                itemBuilder: (_, i) => _featuredCard(_featured[i]),
              ),
            ),
          ),

          // Section: Rating Tertinggi
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 28, 20, 12),
              child: Text('Rating Tertinggi',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111111),
                  )),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => _listItem(_topRated[i], i),
              childCount: _topRated.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _featuredCard(Movie movie) {
    return GestureDetector(
      onTap: () => _onTap(movie),
      child: Container(
        width: 130,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: movie.posterURL != null && movie.posterURL!.isNotEmpty
                  ? Image.network(
                      movie.posterURL!,
                      width: 130,
                      height: 160,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _posterBox(130, 160),
                    )
                  : _posterBox(130, 160),
            ),
            const SizedBox(height: 6),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF222222),
              ),
            ),
            if (movie.imdbRating != null)
              Text(
                '★ ${movie.imdbRating!.toStringAsFixed(1)}',
                style: const TextStyle(fontSize: 11, color: Color(0xFF999999)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _listItem(Movie movie, int index) {
    return GestureDetector(
      onTap: () => _onTap(movie),
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: index < 3 ? const Color(0xFF111111) : const Color(0xFFCCCCCC),
              ),
            ),
            const SizedBox(width: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: movie.posterURL != null && movie.posterURL!.isNotEmpty
                  ? Image.network(
                      movie.posterURL!,
                      width: 44,
                      height: 62,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _posterBox(44, 62),
                    )
                  : _posterBox(44, 62),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111111),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(children: [
                    if (movie.imdbRating != null)
                      Text(
                        '★ ${movie.imdbRating!.toStringAsFixed(1)}',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF999999)),
                      ),
                    if (movie.runtime != null) ...[
                      const Text('  ·  ',
                          style: TextStyle(color: Color(0xFFCCCCCC))),
                      Text('${movie.runtime} min',
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF999999))),
                    ],
                  ]),
                ],
              ),
            ),
            const Icon(Icons.chevron_right,
                size: 18, color: Color(0xFFCCCCCC)),
          ],
        ),
      ),
    );
  }

  Widget _posterBox(double w, double h) {
    return Container(
      width: w,
      height: h,
      color: const Color(0xFFEEEEEE),
    );
  }
}
