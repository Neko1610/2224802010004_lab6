class Song {
  final String title;
  final String artist;
  final String image;
  final String audio;

  Song({
    required this.title,
    required this.artist,
    required this.image,
    required this.audio,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      title: json['name'] ?? '',
      artist: json['artist_name'] ?? '',
      image: json['image'] ?? '',
      audio: json['audio'] ?? '',
    );
  }
}