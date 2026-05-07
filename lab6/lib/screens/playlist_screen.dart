import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/music_provider.dart';
import '../providers/theme_provider.dart';
import 'player_screen.dart';

class PlaylistScreen extends StatelessWidget {
  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<MusicProvider>(context);

    final themeProvider =
        Provider.of<ThemeProvider>(context);

    final isDark =
        themeProvider.isDark;

    final songs = provider.favoriteSongs;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Playlist 🎵',
        ),
      ),

      body: songs.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [
                  Icon(
                    Icons.music_off,
                    size: 90,
                    color:
                        Colors.grey.shade600,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'No songs in playlist',

                    style: TextStyle(
                      color:
                          isDark
                              ? Colors.white
                              : Colors.black,

                      fontSize: 22,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding:
                  const EdgeInsets.all(16),

              itemCount: songs.length,

              itemBuilder: (
                context,
                index,
              ) {
                final song = songs[index];

                return Container(
                  margin:
                      const EdgeInsets.only(
                    bottom: 15,
                  ),

                  decoration: BoxDecoration(
                    color:
                        isDark
                            ? Colors.white10
                            : Colors.grey.shade100,

                    borderRadius:
                        BorderRadius.circular(
                      22,
                    ),
                  ),

                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.all(
                      12,
                    ),

                    leading: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                        16,
                      ),

                      child: Image.network(
                        song.image,

                        width: 65,
                        height: 65,

                        fit: BoxFit.cover,
                      ),
                    ),

                    title: Text(
                      song.title,

                      style: TextStyle(
                        color:
                            isDark
                                ? Colors.white
                                : Colors.black,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      song.artist,

                      style: TextStyle(
                        color:
                            Colors.grey.shade500,
                      ),
                    ),

                    trailing: IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),

                      onPressed: () {
                        provider.toggleFavorite(
                          song,
                        );

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Removed from playlist',
                            ),
                          ),
                        );
                      },
                    ),

                    onTap: () async {
                      await provider
                          .playSong(song);

                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    const PlayerScreen(),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}