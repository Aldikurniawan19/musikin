import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/models/track_model.dart';

class RecentlyPlayedList extends StatelessWidget {
  final List<Track> tracks;
  final void Function(Track track)? onTrackTap;

  const RecentlyPlayedList({
    super.key,
    required this.tracks,
    this.onTrackTap,
  });

  @override
  Widget build(BuildContext context) {
    if (tracks.isEmpty) {
      return const SizedBox(
        height: 170,
        child: Center(
          child: Text(
            'No tracks available',
            style: TextStyle(color: Color(0xFF6D7B6C)),
          ),
        ),
      );
    }

    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: tracks.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final track = tracks[index];
          return _RecentlyPlayedItem(
            imageUrl: track.imageUrl,
            title: track.name,
            subtitle: track.artistName,
            onTap: () => onTrackTap?.call(track),
          );
        },
      ),
    );
  }
}

class _RecentlyPlayedItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _RecentlyPlayedItem({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 120,
        child: Column(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: const Color(0xFFE2E7FF),
                    child: const Icon(Icons.music_note, color: Color(0xFF6D7B6C)),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: const Color(0xFFE2E7FF),
                    child: const Icon(Icons.music_note, color: Color(0xFF6D7B6C)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF131B2E),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: Color(0xFF3D4A3D)),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
