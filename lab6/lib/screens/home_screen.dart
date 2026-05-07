import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/song.dart';
import '../providers/music_provider.dart';
import '../providers/theme_provider.dart';
import '../services/song_service.dart';
import '../widgets/song_tile.dart';
import 'player_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SongService service = SongService();

  List<Song> songs = [];

  List<Song> filteredSongs = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    fetchSongs();
  }

  Future<void> fetchSongs() async {
    try {
      songs = await service.fetchSongs();

      filteredSongs = songs;

      if (mounted) {
        Provider.of<MusicProvider>(
          context,
          listen: false,
        ).setPlaylist(songs);
      }

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      debugPrint(e.toString());
    }
  }

  void searchSong(String value) {
    setState(() {
      filteredSongs = songs.where((song) {
        return song.title.toLowerCase().contains(value.toLowerCase()) ||
            song.artist.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    final isDark = themeProvider.isDark;

    final provider = Provider.of<MusicProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Music App 🎵',
        ),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: [
                /// SEARCH
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search songs...',
                      hintStyle: TextStyle(
                        color: Colors.grey.shade500,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.deepPurple,
                      ),
                    ),
                    onChanged: searchSong,
                  ),
                ),

                /// TITLE
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Trending Songs',
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(
                            20,
                          ),
                        ),
                        child: Text(
                          '${filteredSongs.length} songs',
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                /// LIST SONG
                Expanded(
                  child: filteredSongs.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.music_off,
                                size: 90,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                'No songs found',
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 20,
                          ),
                          itemCount: filteredSongs.length,
                          itemBuilder: (
                            context,
                            index,
                          ) {
                            final song = filteredSongs[index];

                            return Container(
                              margin: const EdgeInsets.only(
                                bottom: 14,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white10
                                    : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(
                                  22,
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(
                                  12,
                                ),
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(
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
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  song.artist,
                                  style: TextStyle(
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                                trailing: IconButton(
                                  icon: Icon(
                                    provider.isFavorite(
                                      song,
                                    )
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: provider.isFavorite(
                                      song,
                                    )
                                        ? Colors.red
                                        : Colors.grey,
                                  ),
                                  onPressed: () {
                                    provider.toggleFavorite(
                                      song,
                                    );

                                    ScaffoldMessenger.of(
                                      context,
                                    ).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          provider.isFavorite(
                                            song,
                                          )
                                              ? 'Added to playlist'
                                              : 'Removed from playlist',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                onTap: () async {
                                  await provider.playSong(
                                    song,
                                  );

                                  if (context.mounted) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const PlayerScreen(),
                                      ),
                                    );
                                  }
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
