import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/track_model.dart';
import '../models/playlist_model.dart';

class JamendoService {
  /// Fetch track untuk featured banner (1 track paling populer minggu ini)
  Future<Track?> getFeaturedTrack() async {
    try {
      final url = ApiConstants.buildUrl('tracks', {
        'order': 'popularity_week',
        'limit': '1',
        'imagesize': '600',
        'include': 'musicinfo',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        if (results.isNotEmpty) {
          return Track.fromJson(results[0]);
        }
      }
    } catch (e) {
      // Error handling silently
    }
    return null;
  }

  /// Fetch track populer (untuk Recently Played / Popular section)
  Future<List<Track>> getPopularTracks({int limit = 10}) async {
    try {
      final url = ApiConstants.buildUrl('tracks', {
        'order': 'popularity_total',
        'limit': limit.toString(),
        'imagesize': '300',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results.map((e) => Track.fromJson(e)).toList();
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }

  /// Fetch track baru untuk "Made For You"
  Future<List<Track>> getMadeForYouTracks({int limit = 6}) async {
    try {
      final url = ApiConstants.buildUrl('tracks', {
        'order': 'releasedate_desc',
        'limit': limit.toString(),
        'imagesize': '400',
        'boost': 'popularity_month',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results.map((e) => Track.fromJson(e)).toList();
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }

  /// Search tracks berdasarkan query
  Future<List<Track>> searchTracks(String query, {int limit = 20}) async {
    if (query.trim().isEmpty) return [];
    try {
      final url = ApiConstants.buildUrl('tracks', {
        'search': query,
        'limit': limit.toString(),
        'imagesize': '300',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results.map((e) => Track.fromJson(e)).toList();
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }

  /// Fetch trending tracks (populer bulan ini)
  Future<List<Track>> getTrendingTracks({int limit = 5}) async {
    try {
      final url = ApiConstants.buildUrl('tracks', {
        'order': 'popularity_month',
        'limit': limit.toString(),
        'imagesize': '400',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results.map((e) => Track.fromJson(e)).toList();
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }

  /// Fetch tracks berdasarkan tag/genre (pop, rock, jazz, electronic, dll)
  Future<List<Track>> getTracksByTag(String tag, {int limit = 20}) async {
    try {
      final url = ApiConstants.buildUrl('tracks', {
        'tags': tag,
        'limit': limit.toString(),
        'imagesize': '300',
        'order': 'popularity_total',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results.map((e) => Track.fromJson(e)).toList();
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }

  /// Fetch playlists dari Jamendo
  Future<List<Playlist>> getPlaylists({int limit = 10}) async {
    try {
      final url = ApiConstants.buildUrl('playlists', {
        'order': 'creationdate_desc',
        'limit': limit.toString(),
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results.map((e) => Playlist.fromJson(e)).toList();
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }

  /// Fetch tracks dari sebuah playlist
  Future<List<Track>> getPlaylistTracks(String playlistId) async {
    try {
      final url = ApiConstants.buildUrl('playlists/tracks', {
        'id[]': playlistId,
        'imagesize': '300',
      });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        if (results.isNotEmpty) {
          final tracks = results[0]['tracks'] as List? ?? [];
          return tracks.map((e) => Track.fromJson(e)).toList();
        }
      }
    } catch (e) {
      // Error handling silently
    }
    return [];
  }
}
