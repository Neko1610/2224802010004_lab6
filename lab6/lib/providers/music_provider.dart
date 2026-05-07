import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../models/song.dart';

class MusicProvider extends ChangeNotifier {
  final AudioPlayer player = AudioPlayer();

  List<Song> playlist = [];

  List<Song> favoriteSongs = [];

  Song? currentSong;

  bool isPlaying = false;

  /// SET PLAYLIST
  void setPlaylist(List<Song> songs) {
    playlist = songs;

    notifyListeners();
  }

  /// PLAY SONG
  Future<void> playSong(Song song) async {
    currentSong = song;

    await player.setUrl(song.audio);

    await player.play();

    isPlaying = true;

    notifyListeners();
  }

  /// PAUSE
  void pauseSong() {
    player.pause();

    isPlaying = false;

    notifyListeners();
  }

  /// RESUME
  void resumeSong() {
    player.play();

    isPlaying = true;

    notifyListeners();
  }

  /// NEXT SONG
  void nextSong() {
    if (currentSong == null) return;

    int currentIndex =
        playlist.indexOf(currentSong!);

    if (currentIndex <
        playlist.length - 1) {
      playSong(
        playlist[currentIndex + 1],
      );
    }
  }

  /// PREVIOUS SONG
  void previousSong() {
    if (currentSong == null) return;

    int currentIndex =
        playlist.indexOf(currentSong!);

    if (currentIndex > 0) {
      playSong(
        playlist[currentIndex - 1],
      );
    }
  }

  /// FAVORITE CHECK
  bool isFavorite(Song song) {
    return favoriteSongs.any(
      (s) => s.audio == song.audio,
    );
  }

  /// ADD / REMOVE FAVORITE
  void toggleFavorite(Song song) {
    if (isFavorite(song)) {
      favoriteSongs.removeWhere(
        (s) => s.audio == song.audio,
      );
    } else {
      favoriteSongs.add(song);
    }

    notifyListeners();
  }

  @override
  void dispose() {
    player.dispose();

    super.dispose();
  }
}