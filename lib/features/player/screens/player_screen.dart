import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:just_audio/just_audio.dart';
import '../../../core/models/track_model.dart';
import '../../../core/services/audio_player_service.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final AudioPlayerService _audioService = AudioPlayerService();

  @override
  void initState() {
    super.initState();
    _audioService.addListener(_onAudioChange);
  }

  @override
  void dispose() {
    _audioService.removeListener(_onAudioChange);
    super.dispose();
  }

  void _onAudioChange() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final track = _audioService.currentTrack;
    if (track == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFFAF8FF),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.music_off_rounded,
                    size: 64, color: Color(0xFF94A3B8)),
                const SizedBox(height: 16),
                const Text(
                  'No track playing',
                  style: TextStyle(fontSize: 18, color: Color(0xFF94A3B8)),
                ),
                const SizedBox(height: 24),
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Go Back'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 24.0,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildAlbumArt(track),
                    const SizedBox(height: 48),
                    _buildTrackInfo(track),
                    const SizedBox(height: 32),
                    _buildProgressBar(),
                    const SizedBox(height: 32),
                    _buildMainControls(),
                    const SizedBox(height: 48),
                    _buildBottomActions(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(
              Icons.expand_more_rounded,
              size: 32,
              color: Color(0xFF131B2E),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Column(
            children: [
              Text(
                'NOW PLAYING',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: const Color(0xFF6D7B6C).withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Jamendo Music',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF131B2E),
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF131B2E)),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumArt(Track track) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow shadow
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF22C55E).withOpacity(0.15),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
          ),
          // Album art
          Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: CachedNetworkImage(
                imageUrl: track.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: const Color(0xFFE2E7FF),
                  child: const Center(
                    child: Icon(Icons.music_note, size: 64, color: Color(0xFF6D7B6C)),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: const Color(0xFFE2E7FF),
                  child: const Center(
                    child: Icon(Icons.music_note, size: 64, color: Color(0xFF6D7B6C)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackInfo(Track track) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                track.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF131B2E),
                  letterSpacing: -0.5,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                track.artistName,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6D7B6C),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(
            Icons.favorite_rounded,
            color: Color(0xFF22C55E),
            size: 28,
          ),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return StreamBuilder<Duration>(
      stream: _audioService.positionStream,
      builder: (context, posSnapshot) {
        return StreamBuilder<Duration?>(
          stream: _audioService.durationStream,
          builder: (context, durSnapshot) {
            final position = posSnapshot.data ?? Duration.zero;
            final duration = durSnapshot.data ?? Duration.zero;
            final maxVal = duration.inMilliseconds.toDouble();
            final curVal = position.inMilliseconds
                .toDouble()
                .clamp(0.0, maxVal > 0 ? maxVal : 1.0);

            return Column(
              children: [
                SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 4.0,
                    activeTrackColor: const Color(0xFF22C55E),
                    inactiveTrackColor: Colors.grey.shade200,
                    thumbColor: Colors.white,
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 6.0),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 14.0),
                  ),
                  child: Slider(
                    value: curVal,
                    max: maxVal > 0 ? maxVal : 1,
                    onChanged: (value) {
                      _audioService
                          .seekTo(Duration(milliseconds: value.toInt()));
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AudioPlayerService.formatDuration(position),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6D7B6C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        AudioPlayerService.formatDuration(duration),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6D7B6C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildMainControls() {
    return StreamBuilder<PlayerState>(
      stream: _audioService.playerStateStream,
      builder: (context, snapshot) {
        final playerState = snapshot.data;
        final isPlaying = playerState?.playing ?? false;
        final processingState = playerState?.processingState;
        final isLoading = processingState == ProcessingState.loading ||
            processingState == ProcessingState.buffering;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(
                Icons.shuffle_rounded,
                color: _audioService.isShuffleOn
                    ? const Color(0xFF22C55E)
                    : const Color(0xFF6D7B6C),
              ),
              onPressed: () {
                _audioService.toggleShuffle();
              },
            ),
            IconButton(
              icon: const Icon(
                Icons.skip_previous_rounded,
                size: 40,
                color: Color(0xFF131B2E),
              ),
              onPressed: () => _audioService.previous(),
            ),
            // Play/Pause Button
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF22C55E),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF22C55E).withOpacity(0.3),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    )
                  : IconButton(
                      icon: Icon(
                        isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 40,
                        color: Colors.white,
                      ),
                      onPressed: () => _audioService.togglePlayPause(),
                    ),
            ),
            IconButton(
              icon: const Icon(
                Icons.skip_next_rounded,
                size: 40,
                color: Color(0xFF131B2E),
              ),
              onPressed: () => _audioService.next(),
            ),
            IconButton(
              icon: Icon(
                Icons.repeat_rounded,
                color: _audioService.isRepeatOn
                    ? const Color(0xFF22C55E)
                    : const Color(0xFF6D7B6C),
              ),
              onPressed: () {
                _audioService.toggleRepeat();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.speaker_rounded, color: Color(0xFF22C55E), size: 20),
                SizedBox(width: 8),
                Text(
                  'This Device',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF22C55E),
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.share_rounded,
                color: Color(0xFF131B2E),
                size: 20,
              ),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(
                Icons.queue_music_rounded,
                color: Color(0xFF131B2E),
                size: 24,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}