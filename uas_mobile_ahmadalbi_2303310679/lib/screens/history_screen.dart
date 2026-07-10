import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../providers/history_provider.dart';
import 'movie_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Movie> get _history => HistoryProvider().history;

  void _confirmClear() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus riwayat?',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        content: const Text('Semua riwayat akan dihapus.',
            style: TextStyle(fontSize: 13, color: Color(0xFF777777))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal',
                style: TextStyle(color: Color(0xFF777777))),
          ),
          TextButton(
            onPressed: () {
              HistoryProvider().clear();
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Hapus',
                style: TextStyle(color: Color(0xFF111111))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Riwayat'),
        actions: [
          if (_history.isNotEmpty)
            TextButton(
              onPressed: _confirmClear,
              child: const Text('Hapus',
                  style: TextStyle(fontSize: 13, color: Color(0xFF777777))),
            ),
          IconButton(
            icon: const Icon(Icons.refresh, size: 20),
            onPressed: () => setState(() {}),
          ),
        ],
      ),
      body: _history.isEmpty ? _buildEmpty() : _buildList(),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.access_time, size: 40, color: Color(0xFFDDDDDD)),
          SizedBox(height: 12),
          Text('Belum ada riwayat',
              style: TextStyle(fontSize: 14, color: Color(0xFFBBBBBB))),
          SizedBox(height: 4),
          Text('Film yang kamu buka akan muncul di sini',
              style: TextStyle(fontSize: 12, color: Color(0xFFCCCCCC))),
        ],
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _history.length,
      itemBuilder: (_, i) {
        final movie = _history[i];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => MovieDetailScreen(movie: movie)),
          ),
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
                  child:
                      movie.posterURL != null && movie.posterURL!.isNotEmpty
                          ? Image.network(
                              movie.posterURL!,
                              width: 44,
                              height: 62,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _box(44, 62),
                            )
                          : _box(44, 62),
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
                      if (movie.genres != null && movie.genres!.isNotEmpty)
                        Text(
                          movie.genres!.take(2).join(', '),
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF999999)),
                        ),
                      if (movie.imdbRating != null)
                        Text(
                          '★ ${movie.imdbRating!.toStringAsFixed(1)}',
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF999999)),
                        ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right,
                    size: 18, color: Color(0xFFCCCCCC)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _box(double w, double h) {
    return Container(width: w, height: h, color: const Color(0xFFEEEEEE));
  }
}
