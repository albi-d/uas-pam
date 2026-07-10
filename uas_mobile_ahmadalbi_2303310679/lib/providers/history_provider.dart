import '../models/movie.dart';

/// Simple singleton untuk menyimpan riwayat film yang diklik
class HistoryProvider {
  static final HistoryProvider _instance = HistoryProvider._internal();
  factory HistoryProvider() => _instance;
  HistoryProvider._internal();

  final List<Movie> _history = [];

  List<Movie> get history => List.unmodifiable(_history);

  void addMovie(Movie movie) {
    // Hindari duplikat berdasarkan id
    final exists = _history.any((m) => m.id == movie.id);
    if (!exists) {
      _history.insert(0, movie); // paling baru di atas
    }
  }

  void clear() {
    _history.clear();
  }
}
