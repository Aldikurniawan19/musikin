import 'package:flutter/material.dart';
import '../../../core/models/playlist_model.dart';

class PlaylistGrid extends StatelessWidget {
  final List<Playlist> playlists;
  final void Function(Playlist playlist)? onPlaylistTap;

  const PlaylistGrid({
    super.key,
    required this.playlists,
    this.onPlaylistTap,
  });

  // Warna latar belakang untuk tiap card playlist (berputar)
  static const List<Color> _colors = [
    Color(0xFFE2E7FF),
    Color(0xFFE8F5E9),
    Color(0xFFFFF3E0),
    Color(0xFFFCE4EC),
    Color(0xFFE0F7FA),
    Color(0xFFF3E5F5),
    Color(0xFFE8EAF6),
    Color(0xFFFFF8E1),
  ];

  static const List<IconData> _icons = [
    Icons.queue_music_rounded,
    Icons.headphones_rounded,
    Icons.music_note_rounded,
    Icons.library_music_rounded,
    Icons.album_rounded,
    Icons.graphic_eq_rounded,
    Icons.audiotrack_rounded,
    Icons.piano_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    if (playlists.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 48),
          child: Column(
            children: [
              Icon(Icons.queue_music_rounded, size: 56, color: Color(0xFF94A3B8)),
              SizedBox(height: 12),
              Text(
                'No playlists found',
                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Playlists',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF131B2E),
              ),
            ),
            Text(
              '${playlists.length} playlists',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF6D7B6C),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Grid Items
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 24,
            crossAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: playlists.length,
          itemBuilder: (context, index) {
            final playlist = playlists[index];
            return _PlaylistItem(
              playlist: playlist,
              bgColor: _colors[index % _colors.length],
              icon: _icons[index % _icons.length],
              onTap: () => onPlaylistTap?.call(playlist),
            );
          },
        ),
      ],
    );
  }
}

class _PlaylistItem extends StatelessWidget {
  final Playlist playlist;
  final Color bgColor;
  final IconData icon;
  final VoidCallback? onTap;

  const _PlaylistItem({
    required this.playlist,
    required this.bgColor,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visual Card
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Large background icon
                  Center(
                    child: Icon(
                      icon,
                      size: 56,
                      color: Colors.black.withOpacity(0.06),
                    ),
                  ),
                  // Play button
                  Positioned(
                    right: 12,
                    bottom: 12,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFF22C55E),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF22C55E).withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Texts
          Text(
            playlist.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF131B2E),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            'by ${playlist.userName}',
            style: const TextStyle(fontSize: 12, color: Color(0xFF6D7B6C)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
