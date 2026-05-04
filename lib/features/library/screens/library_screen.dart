import 'package:flutter/material.dart';
import '../../../core/services/jamendo_service.dart';
import '../../../core/services/audio_player_service.dart';
import '../../../core/models/playlist_model.dart';
import '../../home/widgets/home_app_bar.dart';
import '../widgets/library_header.dart';
import '../widgets/playlist_grid.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final JamendoService _api = JamendoService();
  final AudioPlayerService _audioService = AudioPlayerService();

  List<Playlist> _playlists = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final playlists = await _api.getPlaylists(limit: 10);
    if (mounted) {
      setState(() {
        _playlists = playlists;
        _isLoading = false;
      });
    }
  }

  void _onPlaylistTap(Playlist playlist) async {
    // Fetch tracks dari playlist dan putar
    final tracks = await _api.getPlaylistTracks(playlist.id);
    if (tracks.isNotEmpty) {
      _audioService.playFromQueue(tracks, 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      extendBody: true,
      appBar: const HomeAppBar(),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF22C55E)),
            )
          : RefreshIndicator(
              color: const Color(0xFF22C55E),
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                  left: 20.0,
                  right: 20.0,
                  top: 24.0,
                  bottom: 120.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LibraryHeader(),
                    const SizedBox(height: 24),
                    PlaylistGrid(
                      playlists: _playlists,
                      onPlaylistTap: _onPlaylistTap,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
