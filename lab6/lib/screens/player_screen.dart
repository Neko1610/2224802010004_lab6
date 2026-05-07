import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/music_provider.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MusicProvider>(
      context,
    );

    final song = provider.currentSong;

    if (song == null) {
      return const Scaffold(
        body: Center(
          child: Text('No song selected'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'Now Playing',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
        ),

        child: Column(
          children: [
            const SizedBox(height: 30),

            /// IMAGE
            Container(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(
                      0.4,
                    ),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),

              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(30),

                child: CachedNetworkImage(
                  imageUrl: song.image,
                  width: 320,
                  height: 320,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 40),

            /// TITLE
            Text(
              song.title,
              textAlign: TextAlign.center,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// ARTIST
            Text(
              song.artist,

              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 40),

            /// SLIDER
            StreamBuilder(
              stream:
                  provider.player.positionStream,

              builder: (context, snapshot) {
                final position =
                    snapshot.data ??
                        Duration.zero;

                final duration =
                    provider.player.duration ??
                        Duration.zero;

                return Column(
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(
                        context,
                      ).copyWith(
                        activeTrackColor:
                            Colors.deepPurple,
                        inactiveTrackColor:
                            Colors.white24,
                        thumbColor:
                            Colors.deepPurple,
                        overlayColor:
                            Colors.deepPurple
                                .withOpacity(0.2),
                      ),

                      child: Slider(
                        value: position.inSeconds
                            .toDouble()
                            .clamp(
                              0,
                              duration.inSeconds
                                  .toDouble(),
                            ),

                        max: duration
                                    .inSeconds ==
                                0
                            ? 1
                            : duration
                                .inSeconds
                                .toDouble(),

                        onChanged: (value) {
                          provider.player.seek(
                            Duration(
                              seconds:
                                  value.toInt(),
                            ),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),

                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,

                        children: [
                          Text(
                            formatDuration(
                              position,
                            ),

                            style:
                                const TextStyle(
                              color:
                                  Colors.white70,
                            ),
                          ),

                          Text(
                            formatDuration(
                              duration,
                            ),

                            style:
                                const TextStyle(
                              color:
                                  Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),

            const Spacer(),

            /// CONTROLS
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

              children: [
                /// PREVIOUS
                IconButton(
                  iconSize: 45,

                  onPressed: () {
                    provider.previousSong();
                  },

                  icon: const Icon(
                    Icons.skip_previous_rounded,
                    color: Colors.white,
                  ),
                ),

                /// PLAY / PAUSE
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.deepPurple,
                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.deepPurple
                                .withOpacity(0.5),
                        blurRadius: 20,
                      ),
                    ],
                  ),

                  child: IconButton(
                    iconSize: 70,

                    onPressed: () {
                      if (provider.isPlaying) {
                        provider.pauseSong();
                      } else {
                        provider.resumeSong();
                      }
                    },

                    icon: Icon(
                      provider.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,

                      color: Colors.white,
                    ),
                  ),
                ),

                /// NEXT
                IconButton(
                  iconSize: 45,

                  onPressed: () {
                    provider.nextSong();
                  },

                  icon: const Icon(
                    Icons.skip_next_rounded,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    final seconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    return '$minutes:$seconds';
  }
}