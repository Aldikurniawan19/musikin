class Playlist {
  final String id;
  final String name;
  final String creationDate;
  final String userId;
  final String userName;
  final String zip;

  const Playlist({
    required this.id,
    required this.name,
    required this.creationDate,
    required this.userId,
    required this.userName,
    required this.zip,
  });

  factory Playlist.fromJson(Map<String, dynamic> json) {
    return Playlist(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown Playlist',
      creationDate: json['creationdate']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      userName: json['user_name']?.toString() ?? 'Unknown',
      zip: json['zip']?.toString() ?? '',
    );
  }
}
