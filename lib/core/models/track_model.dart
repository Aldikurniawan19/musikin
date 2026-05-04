class Track {
  final String id;
  final String name;
  final int duration;
  final String artistName;
  final String artistId;
  final String albumName;
  final String albumId;
  final String imageUrl;
  final String audioUrl;
  final String releaseDate;

  const Track({
    required this.id,
    required this.name,
    required this.duration,
    required this.artistName,
    required this.artistId,
    required this.albumName,
    required this.albumId,
    required this.imageUrl,
    required this.audioUrl,
    required this.releaseDate,
  });

  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown',
      duration: json['duration'] is int
          ? json['duration']
          : int.tryParse(json['duration']?.toString() ?? '0') ?? 0,
      artistName: json['artist_name']?.toString() ?? 'Unknown Artist',
      artistId: json['artist_id']?.toString() ?? '',
      albumName: json['album_name']?.toString() ?? 'Unknown Album',
      albumId: json['album_id']?.toString() ?? '',
      imageUrl: json['album_image']?.toString() ??
          json['image']?.toString() ??
          '',
      audioUrl: json['audio']?.toString() ?? '',
      releaseDate: json['releasedate']?.toString() ?? '',
    );
  }

  /// Memformat durasi detik ke format mm:ss
  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}
