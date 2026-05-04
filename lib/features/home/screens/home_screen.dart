import 'package:flutter/material.dart';
// Import Core Widgets
import '../../../core/widgets/section_title.dart';
import '../../../core/services/jamendo_service.dart';
import '../../../core/services/audio_player_service.dart';
import '../../../core/models/track_model.dart';
// Import Home Widgets
import '../widgets/home_app_bar.dart';
import '../widgets/featured_banner.dart';
import '../widgets/recently_played_list.dart';
import '../widgets/made_for_you_bento.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final JamendoService _api = JamendoService();
  final AudioPlayerService _audioService = AudioPlayerService();

  Track? _featuredTrack;
  List<Track> _popularTracks = [];
  List<Track> _madeForYouTracks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);

    final results = await Future.wait([
      _api.getFeaturedTrack(),
      _api.getPopularTracks(limit: 10),
      _api.getMadeForYouTracks(limit: 6),
    ]);

    if (mounted) {
      setState(() {
        _featuredTrack = results[0] as Track?;
        _popularTracks = results[1] as List<Track>;
        _madeForYouTracks = results[2] as List<Track>;
        _isLoading = false;
      });
    }
  }

  void _onTrackTap(Track track, List<Track> queue) {
    final index = queue.indexOf(track);
    _audioService.playFromQueue(queue, index >= 0 ? index : 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      extendBody: true,
      appBar: const HomeAppBar(),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF22C55E),
              ),
            )
          : RefreshIndicator(
              color: const Color(0xFF22C55E),
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                  left: 20.0,
                  right: 20.0,
                  top: 16.0,
                  bottom: 120.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_featuredTrack != null)
                      FeaturedBanner(
                        track: _featuredTrack!,
                        onTap: () => _onTrackTap(
                          _featuredTrack!,
                          [_featuredTrack!, ..._popularTracks],
                        ),
                      ),
                    const SizedBox(height: 32),
                    const SectionTitle(title: 'Popular Tracks'),
                    const SizedBox(height: 16),
                    RecentlyPlayedList(
                      tracks: _popularTracks,
                      onTrackTap: (track) => _onTrackTap(track, _popularTracks),
                    ),
                    const SizedBox(height: 32),
                    const SectionTitle(title: 'Fresh Releases'),
                    const SizedBox(height: 16),
                    MadeForYouBento(
                      tracks: _madeForYouTracks,
                      onTrackTap: (track) =>
                          _onTrackTap(track, _madeForYouTracks),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
