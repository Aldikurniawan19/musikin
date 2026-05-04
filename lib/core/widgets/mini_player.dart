import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:just_audio/just_audio.dart';
import '../services/audio_player_service.dart';

class MiniPlayer extends StatefulWidget {
  final VoidCallback? onTap;

  const MiniPlayer({super.key, this.onTap});

  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}

class _MiniPlayerState extends State<MiniPlayer> with SingleTickerProviderStateMixin {
  final AudioPlayerService _audioService = AudioPlayerService();
  late AnimationController _animController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    ));
    _audioService.addListener(_onAudioChange);
    if (_audioService.currentTrack != null) {
      _animController.forward();
    }
  }

  @override
  void dispose() {
    _audioService.removeListener(_onAudioChange);
    _animController.dispose();
    super.dispose();
  }

  void _onAudioChange() {
    if (mounted) {
      if (_audioService.currentTrack != null) {
        _animController.forward();
      } else {
        _animController.reverse();
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final track = _audioService.currentTrack;
    if (track == null) return const SizedBox.shrink();

    return SlideTransition(
      position: _slideAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF131B2E),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  // Album art
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: track.imageUrl,
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        width: 44,
                        height: 44,
                        color: const Color(0xFF2A3142),
                        child: const Icon(Icons.music_note,
                            color: Colors.white38, size: 20),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 44,
                        height: 44,
                        color: const Color(0xFF2A3142),
                        child: const Icon(Icons.music_note,
                            color: Colors.white38, size: 20),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Track info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          track.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          track.artistName,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 11,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Controls
                  StreamBuilder<PlayerState>(
                    stream: _audioService.playerStateStream,
                    builder: (context, snapshot) {
                      final isPlaying = snapshot.data?.playing ?? false;
                      final isLoading =
                          snapshot.data?.processingState == ProcessingState.loading ||
                              snapshot.data?.processingState ==
                                  ProcessingState.buffering;

                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isLoading)
                            const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Color(0xFF22C55E),
                                strokeWidth: 2,
                              ),
                            )
                          else
                            GestureDetector(
                              onTap: () => _audioService.togglePlayPause(),
                              child: Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF22C55E),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isPlaying
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () => _audioService.next(),
                            child: const Icon(
                              Icons.skip_next_rounded,
                              color: Colors.white70,
                              size: 28,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
              // Progress bar
              const SizedBox(height: 6),
              StreamBuilder<Duration>(
                stream: _audioService.positionStream,
                builder: (context, posSnapshot) {
                  return StreamBuilder<Duration?>(
                    stream: _audioService.durationStream,
                    builder: (context, durSnapshot) {
                      final pos =
                          posSnapshot.data?.inMilliseconds.toDouble() ?? 0;
                      final dur =
                          durSnapshot.data?.inMilliseconds.toDouble() ?? 1;
                      final progress = dur > 0 ? (pos / dur).clamp(0.0, 1.0) : 0.0;

                      return ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: Colors.white10,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF22C55E)),
                          minHeight: 3,
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
