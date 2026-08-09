import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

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
        scaffoldBackgroundColor: const Color(0xFF0B0D12),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF2F8A),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Song {
  final String title;
  final String artist;
  final String image;
  final String url;

  const Song({
    required this.title,
    required this.artist,
    required this.image,
    required this.url,
  });
}

const songs = [
  Song(
    title: 'Demo Sunrise',
    artist: 'Jaan Music',
    image: 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=800',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
  ),
  Song(
    title: 'Demo Night',
    artist: 'Jaan Music',
    image: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=800',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
  ),
  Song(
    title: 'Demo Chill',
    artist: 'Jaan Music',
    image: 'https://images.unsplash.com/photo-1518609878373-06d740f60d8b?w=800',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AudioPlayer player = AudioPlayer();
  Song? currentSong;
  int selectedTab = 0;

  Future<void> playSong(Song song) async {
    try {
      if (currentSong?.url != song.url) {
        await player.setUrl(song.url);
        setState(() => currentSong = song);
      }
      await player.play();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Song play nahi ho saka')),
      );
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      homePage(),
      searchPage(),
      libraryPage(),
      profilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedTab]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF11141B),
        selectedIndex: selectedTab,
        onDestinationSelected: (i) {
          setState(() => selectedTab = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_music_outlined),
            label: 'Library',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
      bottomSheet:
          currentSong == null ? null : miniPlayer(),
    );
  }

  Widget homePage() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: const Color(0xFF0B0D12),
          title: const Text(
            'Jaan ❤️',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 190,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF4A125E),
                    Color(0xFF151A40),
                  ],
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Feel the Music',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Stream. Love. Repeat. ❤️'),
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Text(
              'Trending Now',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SliverList.builder(
          itemCount: songs.length,
          itemBuilder: (context, index) {
            final song = songs[index];

            return ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  song.image,
                  width: 58,
                  height: 58,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                song.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(song.artist),
              trailing: IconButton(
                icon: const Icon(
                  Icons.play_circle_fill,
                  size: 38,
                ),
                onPressed: () => playSong(song),
              ),
              onTap: () => playSong(song),
            );
          },
        ),
        const SliverToBoxAdapter(
          child: SizedBox(height: 100),
        ),
      ],
    );
  }

  Widget searchPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Search',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Songs, artists, albums...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: const Color(0xFF171A22),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Popular',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              'Love',
              'Chill',
              'Party',
              'Workout',
              'Lofi',
            ].map((x) => Chip(label: Text(x))).toList(),
          ),
        ],
      ),
    );
  }

  Widget libraryPage() {
    return const Center(
      child: Text(
        'Your playlists will appear here 🎵',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  Widget profilePage() {
    return const Center(
      child: Text(
        'Jaan Music Profile',
        style: TextStyle(fontSize: 22),
      ),
    );
  }

  Widget miniPlayer() {
    return Material(
      color: const Color(0xFF191C25),
      child: SafeArea(
        top: false,
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              currentSong!.image,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(currentSong!.title),
          subtitle: Text(currentSong!.artist),
          trailing: StreamBuilder<PlayerState>(
            stream: player.playerStateStream,
            builder: (context, snapshot) {
              final playing = snapshot.data?.playing ?? false;

              return IconButton(
                icon: Icon(
                  playing
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                  size: 40,
                ),
                onPressed: () {
                  playing ? player.pause() : player.play();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
