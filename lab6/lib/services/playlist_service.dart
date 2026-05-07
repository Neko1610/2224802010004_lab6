import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/song.dart';

class PlaylistService {
  final firestore =
      FirebaseFirestore.instance;

  final user =
      FirebaseAuth.instance.currentUser;

  Future<void> addSong(Song song) async {
    await firestore
        .collection('users')
        .doc(user!.uid)
        .collection('playlist')
        .add({
      'title': song.title,
      'artist': song.artist,
      'image': song.image,
      'audio': song.audio,
    });
  }
}