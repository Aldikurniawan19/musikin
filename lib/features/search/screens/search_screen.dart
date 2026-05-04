import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/services/jamendo_service.dart';
import '../../../core/services/audio_player_service.dart';
import '../../../core/models/track_model.dart';
import '../../home/widgets/home_app_bar.dart';
import '../widgets/search_input_bar.dart';
import '../widgets/search_results_list.dart';
import '../widgets/trending_now_section.dart';
import '../widgets/browse_categories.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final JamendoService _api = JamendoService();
  final AudioPlayerService _audioService = AudioPlayerService();

  List<Track> _trendingTracks = [];
  List<Track> _searchResults = [];
  bool _isLoadingTrending = true;
  bool _isSearching = false;
  bool _hasSearched = false;
  String _currentQuery = '';
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadTrending();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadTrending() async {
    final tracks = await _api.getTrendingTracks(limit: 5);
    if (mounted) {
      setState(() {
        _trendingTracks = tracks;
        _isLoadingTrending = false;
      });
    }
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _currentQuery = query;

    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _hasSearched = false;
        _isSearching = false;
      });
      return;
    }

    setState(() => _isSearching = true);
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final results = await _api.searchTracks(query);
      if (mounted && _currentQuery == query) {
        setState(() {
          _searchResults = results;
          _hasSearched = true;
          _isSearching = false;
        });
      }
    });
  }

  void _onTrackTap(Track track) {
    final queue = _hasSearched ? _searchResults : _trendingTracks;
    final index = queue.indexOf(track);
    _audioService.playFromQueue(queue, index >= 0 ? index : 0);
  }

  void _onCategoryTap(String tag) async {
    setState(() {
      _isSearching = true;
      _hasSearched = true;
    });
    final results = await _api.getTracksByTag(tag);
    if (mounted) {
      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      extendBody: true,
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20.0,
          top: 24.0,
          bottom: 120.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchInputBar(onChanged: _onSearchChanged),
            const SizedBox(height: 16),

            // Show search results or default content
            if (_isSearching)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFF22C55E)),
                ),
              )
            else if (_hasSearched)
              SearchResultsList(
                tracks: _searchResults,
                onTrackTap: _onTrackTap,
              )
            else ...[
              // Default content when not searching
              if (!_isLoadingTrending)
                TrendingNowSection(
                  tracks: _trendingTracks,
                  onTrackTap: _onTrackTap,
                ),
              const SizedBox(height: 32),
              BrowseCategories(onCategoryTap: _onCategoryTap),
            ],
          ],
        ),
      ),
    );
  }
}
