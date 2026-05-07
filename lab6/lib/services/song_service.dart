import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/song.dart';

class SongService {
  static const String clientId = 'c5421dc7';

  Future<List<Song>> fetchSongs() async {
    final url =
        'https://api.jamendo.com/v3.0/tracks/?client_id=$clientId&format=json&limit=30';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List results = data['results'];

      return results.map((e) => Song.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load songs');
    }
  }
}