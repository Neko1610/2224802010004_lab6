import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/song.dart';
import '../services/playlist_service.dart';

class SongTile extends StatelessWidget {
  final Song song;

  final VoidCallback onTap;

  const SongTile({
    super.key,
    required this.song,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius:
              BorderRadius.circular(10),
          child: CachedNetworkImage(
            imageUrl: song.image,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),

        title: Text(song.title),

        subtitle: Text(song.artist),

        trailing: IconButton(
          icon: const Icon(
            Icons.favorite_border,
          ),
          onPressed: () async {
            await PlaylistService()
                .addSong(song);

            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  'Added to playlist',
                ),
              ),
            );
          },
        ),

        onTap: onTap,
      ),
    );
  }
}