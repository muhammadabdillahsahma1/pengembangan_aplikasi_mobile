class Character {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> films;
  final List<String> tvShows;
  final List<String> videoGames;

  Character({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.films,
    required this.tvShows,
    required this.videoGames,
  });

  factory Character.fromJson(Map<String, dynamic> data) {
    return Character(
      id: data["_id"],
      name: data["name"] ?? "Unknown",
      imageUrl: data["imageUrl"] ?? "",
      films: List<String>.from(data["films"] ?? []),
      tvShows: List<String>.from(data["tvShows"] ?? []),
      videoGames: List<String>.from(data["videoGames"] ?? []),
    );
  }
}
