import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import '../models/track_model.dart';

class AudioPlayerService extends ChangeNotifier {
  static final AudioPlayerService _instance = AudioPlayerService._internal();
  factory AudioPlayerService() => _instance;
  AudioPlayerService._internal();

  final AudioPlayer _player = AudioPlayer();

  Track? _currentTrack;
  List<Track> _queue = [];
  int _currentIndex = -1;
  bool _isShuffleOn = false;
  bool _isRepeatOn = false;

  // Getters
  Track? get currentTrack => _currentTrack;
  List<Track> get queue => _queue;
  int get currentIndex => _currentIndex;
  bool get isShuffleOn => _isShuffleOn;
  bool get isRepeatOn => _isRepeatOn;
  AudioPlayer get player => _player;

  /// Stream dari player state
  Stream<PlayerState> get playerStateStream => _player.playerStateStream;

  /// Stream posisi saat ini
  Stream<Duration> get positionStream => _player.positionStream;

  /// Stream durasi total
  Stream<Duration?> get durationStream => _player.durationStream;

  /// Apakah sedang playing
  bool get isPlaying => _player.playing;

  /// Posisi saat ini (non-stream)
  Duration get position => _player.position;

  /// Durasi total (non-stream)
  Duration? get duration => _player.duration;

  /// Inisialisasi listener
  void init() {
    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _onTrackCompleted();
      }
      notifyListeners();
    });

    _player.positionStream.listen((_) {
      // Notify untuk update UI
    });
  }

  /// Play sebuah track (single)
  Future<void> playTrack(Track track) async {
    _currentTrack = track;
    notifyListeners();
    try {
      await _player.setUrl(track.audioUrl);
      await _player.play();
    } catch (e) {
      debugPrint('Error playing track: $e');
    }
  }

  /// Play dari antrian pada index tertentu
  Future<void> playFromQueue(List<Track> tracks, int index) async {
    _queue = List.from(tracks);
    _currentIndex = index;
    if (index >= 0 && index < tracks.length) {
      await playTrack(tracks[index]);
    }
  }

  /// Pause
  Future<void> pause() async {
    await _player.pause();
    notifyListeners();
  }

  /// Resume
  Future<void> resume() async {
    await _player.play();
    notifyListeners();
  }

  /// Toggle play/pause
  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await pause();
    } else {
      await resume();
    }
  }

  /// Stop
  Future<void> stop() async {
    await _player.stop();
    _currentTrack = null;
    _currentIndex = -1;
    notifyListeners();
  }

  /// Seek ke posisi tertentu
  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
  }

  /// Next track
  Future<void> next() async {
    if (_queue.isEmpty) return;
    if (_currentIndex < _queue.length - 1) {
      _currentIndex++;
      await playTrack(_queue[_currentIndex]);
    } else if (_isRepeatOn) {
      _currentIndex = 0;
      await playTrack(_queue[_currentIndex]);
    }
  }

  /// Previous track
  Future<void> previous() async {
    if (_queue.isEmpty) return;
    // Jika posisi > 3 detik, restart track saat ini
    if (_player.position.inSeconds > 3) {
      await _player.seek(Duration.zero);
      return;
    }
    if (_currentIndex > 0) {
      _currentIndex--;
      await playTrack(_queue[_currentIndex]);
    } else if (_isRepeatOn) {
      _currentIndex = _queue.length - 1;
      await playTrack(_queue[_currentIndex]);
    }
  }

  /// Toggle shuffle
  void toggleShuffle() {
    _isShuffleOn = !_isShuffleOn;
    if (_isShuffleOn && _queue.isNotEmpty) {
      final current = _queue[_currentIndex];
      _queue.shuffle();
      // Pindahkan track yang sedang diputar ke posisi pertama
      _queue.remove(current);
      _queue.insert(0, current);
      _currentIndex = 0;
    }
    notifyListeners();
  }

  /// Toggle repeat
  void toggleRepeat() {
    _isRepeatOn = !_isRepeatOn;
    notifyListeners();
  }

  /// Dipanggil saat track selesai
  void _onTrackCompleted() {
    if (_isRepeatOn && _queue.isEmpty) {
      // Repeat single track
      _player.seek(Duration.zero);
      _player.play();
    } else {
      next();
    }
  }

  /// Format durasi ke string mm:ss
  static String formatDuration(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
