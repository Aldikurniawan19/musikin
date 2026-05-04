import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/models/track_model.dart';

class MadeForYouBento extends StatelessWidget {
  final List<Track> tracks;
  final void Function(Track track)? onTrackTap;

  const MadeForYouBento({
    super.key,
    required this.tracks,
    this.onTrackTap,
  });

  @override
  Widget build(BuildContext context) {
    if (tracks.isEmpty) {
      return const SizedBox(
        height: 180,
        child: Center(
          child: Text(
            'No tracks available',
            style: TextStyle(color: Color(0xFF6D7B6C)),
          ),
        ),
      );
    }

    return Column(
      children: [
        // Large Card (first track)
        if (tracks.isNotEmpty)
          GestureDetector(
            onTap: () => onTrackTap?.call(tracks[0]),
            child: _LargeCard(track: tracks[0]),
          ),
        const SizedBox(height: 16),

        // Small Cards Row (next 2 tracks)
        if (tracks.length >= 3)
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onTrackTap?.call(tracks[1]),
                  child: _SmallCard(track: tracks[1]),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GestureDetector(
                  onTap: () => onTrackTap?.call(tracks[2]),
                  child: _SmallCard(track: tracks[2]),
                ),
              ),
            ],
          ),

        // Additional track list
        if (tracks.length > 3) ...[
          const SizedBox(height: 16),
          ...tracks.skip(3).take(3).map((track) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TrackTile(
                  track: track,
                  onTap: () => onTrackTap?.call(track),
                ),
              )),
        ],
      ],
    );
  }
}

class _LargeCard extends StatelessWidget {
  final Track track;

  const _LargeCard({required this.track});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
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
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: track.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: const Color(0xFFE2E7FF)),
              errorWidget: (context, url, error) => Container(
                color: const Color(0xFFE2E7FF),
                child: const Icon(Icons.music_note, size: 48, color: Color(0xFF6D7B6C)),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    track.artistName,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallCard extends StatelessWidget {
  final Track track;

  const _SmallCard({required this.track});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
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
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: track.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: const Color(0xFFEAEDFF)),
              errorWidget: (context, url, error) => Container(
                color: const Color(0xFFEAEDFF),
                child: const Icon(Icons.music_note, color: Color(0xFF6D7B6C)),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    track.artistName,
                    style: const TextStyle(fontSize: 11, color: Colors.white70),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackTile extends StatelessWidget {
  final Track track;
  final VoidCallback? onTap;

  const _TrackTile({required this.track, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: track.imageUrl,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(width: 48, height: 48, color: const Color(0xFFE2E7FF)),
                errorWidget: (context, url, error) =>
                    Container(width: 48, height: 48, color: const Color(0xFFE2E7FF)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF131B2E),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    track.artistName,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF6D7B6C)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Text(
              track.formattedDuration,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6D7B6C)),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.play_circle_fill_rounded,
                color: Color(0xFF22C55E), size: 28),
          ],
        ),
      ),
    );
  }
}
