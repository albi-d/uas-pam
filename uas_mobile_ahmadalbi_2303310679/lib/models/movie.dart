class Movie {
  final int id;
  final String title;
  final String? posterURL;
  final double? imdbRating;
  final List<String>? genres;
  final int? runtime;
  final String? overview;
  final String? releaseDate;
  final String? backdropURL;

  Movie({
    required this.id,
    required this.title,
    this.posterURL,
    this.imdbRating,
    this.genres,
    this.runtime,
    this.overview,
    this.releaseDate,
    this.backdropURL,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown Title',
      posterURL: json['posterURL'],
      imdbRating: json['imdbRating'] != null
          ? (json['imdbRating'] as num).toDouble()
          : null,
      genres:
          json['genres'] != null ? List<String>.from(json['genres']) : null,
      runtime: json['runtime'],
      overview: json['overview'],
      releaseDate: json['releaseDate'],
      backdropURL: json['backdropURL'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'posterURL': posterURL,
      'imdbRating': imdbRating,
      'genres': genres,
      'runtime': runtime,
      'overview': overview,
      'releaseDate': releaseDate,
      'backdropURL': backdropURL,
    };
  }
}
