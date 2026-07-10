import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../providers/history_provider.dart';
import 'movie_detail_screen.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  final MovieService _movieService = MovieService();
  final TextEditingController _search = TextEditingController();
  List<Movie> _all = [];
  List<Movie> _filtered = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      final movies = await _movieService.fetchHorrorMovies();
      if (!mounted) return;
      setState(() {
        _all = movies;
        _filtered = movies;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() { _error = e.toString(); _isLoading = false; });
    }
  }

  void _onSearch(String q) {
    setState(() {
      _filtered = q.isEmpty
          ? _all
          : _all.where((m) =>
              m.title.toLowerCase().contains(q.toLowerCase())).toList();
    });
  }

  void _onTap(Movie movie) {
    HistoryProvider().addMovie(movie);
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Movies'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, size: 20),
            onPressed: _load,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _search,
              onChanged: _onSearch,
              style: const TextStyle(
                  fontSize: 14, color: Color(0xFF111111)),
              decoration: InputDecoration(
                hintText: 'Cari film...',
                hintStyle:
                    const TextStyle(color: Color(0xFFBBBBBB), fontSize: 14),
                prefixIcon: const Icon(Icons.search,
                    color: Color(0xFFBBBBBB), size: 20),
                suffixIcon: _search.text.isNotEmpty
                    ? GestureDetector(
                        onTap: () {
                          _search.clear();
                          _onSearch('');
                        },
                        child: const Icon(Icons.close,
                            color: Color(0xFFBBBBBB), size: 18),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFFEEEEEE)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFFEEEEEE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF111111)),
                ),
              ),
            ),
          ),

          // Body
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(
                    strokeWidth: 2, color: Color(0xFF111111)))
                : _error != null
                    ? _buildError()
                    : _buildList(),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('Gagal memuat',
            style: TextStyle(fontSize: 15, color: Color(0xFF333333))),
        const SizedBox(height: 8),
        TextButton(
          onPressed: _load,
          child: const Text('Coba lagi',
              style: TextStyle(color: Color(0xFF111111))),
        ),
      ]),
    );
  }

  Widget _buildList() {
    if (_filtered.isEmpty) {
      return const Center(
        child: Text('Tidak ada hasil',
            style: TextStyle(color: Color(0xFFBBBBBB), fontSize: 14)),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _filtered.length,
      itemBuilder: (_, i) => _item(_filtered[i]),
    );
  }

  Widget _item(Movie movie) {
    return GestureDetector(
      onTap: () => _onTap(movie),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: movie.posterURL != null && movie.posterURL!.isNotEmpty
                  ? Image.network(
                      movie.posterURL!,
                      width: 52,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _box(52, 72),
                    )
                  : _box(52, 72),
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
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111111),
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (movie.genres != null && movie.genres!.isNotEmpty)
                    Text(
                      movie.genres!.take(2).join(', '),
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF999999)),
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
                          style: TextStyle(color: Color(0xFFDDDDDD))),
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

  Widget _box(double w, double h) {
    return Container(width: w, height: h, color: const Color(0xFFEEEEEE));
  }
}
