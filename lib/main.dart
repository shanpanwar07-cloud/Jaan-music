import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const JaanMusicApp());
}

class JaanMusicApp extends StatelessWidget {
  const JaanMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jaan Music',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.pinkAccent,
      ),
      home: const HomeScreen(),
    );
  }
}

class Song {
  final String title;
  final String artist;
  final String imageUrl;
  final String audioUrl;

  Song({
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.audioUrl,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      title: json['title'] ?? 'Unknown Title',
      artist: json['artist'] ?? 'Unknown Artist',
      imageUrl: json['imageUrl'] ?? 'https://picsum.photos/200',
      audioUrl: json['audioUrl'] ?? '',
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Song? currentSong;
  bool isPlaying = false;
  List<Song> songs = [];
  bool isLoading = true;

  // Aap is URL ki jagah apna Firebase ya GitHub Raw JSON link daal sakte hain
  final String apiUrl = "https://raw.githubusercontent.com/ytdl-org/youtube-dl/master/example_data/test.json";

  @override
  void initState() {
    super.initState();
    _fetchSongsFromCloud();
  }

  Future<void> _fetchSongsFromCloud() async {
    try {
      // Direct sample JSON database (demo playlist)
      final sampleData = [
        {
          "title": "Chill Breeze",
          "artist": "Jaan Music Beats",
          "imageUrl": "https://picsum.photos/id/10/300/300",
          "audioUrl": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"
        },
        {
          "title": "Night Melody",
          "artist": "Jaan Music Studio",
          "imageUrl": "https://picsum.photos/id/20/300/300",
          "audioUrl": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3"
        },
        {
          "title": "Sunrise Vibes",
          "artist": "Jaan Music Originals",
          "imageUrl": "https://picsum.photos/id/30/300/300",
          "audioUrl": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3"
        },
        {
          "title": "Romantic Lo-Fi",
          "artist": "AmanZaid Specials",
          "imageUrl": "https://picsum.photos/id/40/300/300",
          "audioUrl": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3"
        }
      ];

      setState(() {
        songs = sampleData.map((e) => Song.fromJson(e)).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _togglePlay(Song song) {
    setState(() {
      if (currentSong?.title == song.title) {
        isPlaying = !isPlaying;
      } else {
        currentSong = song;
        isPlaying = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Row(
          children: [
            Text('Jaan ', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('❤️', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.pinkAccent))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.pinkAccent, Colors.deepPurple],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cloud Library Active',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Stream unlimited beats online ❤️',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Online Playlist',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: songs.length,
                    itemBuilder: (context, index) {
                      final song = songs[index];
                      final isThisPlaying = currentSong?.title == song.title && isPlaying;

                      return Card(
                        color: const Color(0xFF1E1E1E),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              song.imageUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 50,
                                height: 50,
                                color: Colors.grey[800],
                                child: const Icon(Icons.music_note, color: Colors.white),
                              ),
                            ),
                          ),
                          title: Text(
                            song.title,
                            style: TextStyle(
                              color: isThisPlaying ? Colors.pinkAccent : Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            song.artist,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              isThisPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                              size: 38,
                              color: isThisPlaying ? Colors.pinkAccent : Colors.white,
                            ),
                            onPressed: () => _togglePlay(song),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
      bottomSheet: currentSong != null
          ? Container(
              color: const Color(0xFF282828),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      currentSong!.imageUrl,
                      width: 45,
                      height: 45,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment:CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentSong!.title,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          currentSong!.artist,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.pinkAccent,
                      size: 32,
                    ),
                    onPressed: () => _togglePlay(currentSong!),
                  ),
                ],
              ),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E1E1E),
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: 'Library'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
