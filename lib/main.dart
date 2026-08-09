import 'package:flutter/material.dart';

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
      home: const MainNavigationScreen(),
    );
  }
}

class Song {
  final String title;
  final String artist;
  final String imageUrl;

  Song({
    required this.title,
    required this.artist,
    required this.imageUrl,
  });
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  Song? currentSong;
  bool isPlaying = false;

  final List<Song> songs = [
    Song(
      title: "Chill Breeze",
      artist: "Jaan Music Beats",
      imageUrl: "https://picsum.photos/id/10/300/300",
    ),
    Song(
      title: "Night Melody",
      artist: "Jaan Music Studio",
      imageUrl: "https://picsum.photos/id/20/300/300",
    ),
    Song(
      title: "Sunrise Vibes",
      artist: "Jaan Music Originals",
      imageUrl: "https://picsum.photos/id/30/300/300",
    ),
    Song(
      title: "Romantic Lo-Fi",
      artist: "AmanZaid Specials",
      imageUrl: "https://picsum.photos/id/40/300/300",
    ),
  ];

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
    final List<Widget> pages = [
      _buildHomeScreen(),
      _buildDiscoverScreen(),
      _buildLibraryScreen(),
      _buildProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Text(
              _getAppBarTitle(_selectedIndex),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            if (_selectedIndex == 0) const Text(' ❤️', style: TextStyle(fontSize: 20)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: pages[_selectedIndex],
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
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

  String _getAppBarTitle(int index) {
    switch (index) {
      case 0:
        return 'Jaan';
      case 1:
        return 'Discover';
      case 2:
        return 'My Library';
      case 3:
        return 'User Profile';
      default:
        return 'Jaan Music';
    }
  }

  // --- TAB 1: HOME SCREEN ---
  Widget _buildHomeScreen() {
    return SingleChildScrollView(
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
                  'Feel the Music',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  'Stream. Love. Repeat. ❤️',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Trending Songs',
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
    );
  }

  // --- TAB 2: DISCOVER SCREEN ---
  Widget _buildDiscoverScreen() {
    final categories = ['Pop', 'Lo-Fi', 'Hip Hop', 'Acoustic', 'Rock', 'Romantic'];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search songs, artists, playlists...',
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFF1E1E1E),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Browse Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.pinkAccent.withOpacity(0.4)),
                  ),
                  child: Text(
                    categories[index],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- TAB 3: LIBRARY SCREEN ---
  Widget _buildLibraryScreen() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        ListTile(
          leading: Icon(Icons.favorite, color: Colors.pinkAccent, size: 30),
          title: Text('Liked Songs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text('12 songs', style: TextStyle(color: Colors.grey)),
        ),
        Divider(color: Colors.grey),
        ListTile(
          leading: Icon(Icons.playlist_play, color: Colors.purpleAccent, size: 30),
          title: Text('My Playlist #1', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text('8 songs', style: TextStyle(color: Colors.grey)),
        ),
        Divider(color: Colors.grey),
        ListTile(
          leading: Icon(Icons.download_done, color: Colors.greenAccent, size: 30),
          title: Text('Downloaded', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text('Offline available', style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }

  // --- TAB 4: PROFILE SCREEN ---
  Widget _buildProfileScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.pinkAccent,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'User Profile',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text(
            'jaan.music@user.com',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard('Playlists', '3'),
              _buildStatCard('Favorites', '12'),
              _buildStatCard('Followers', '120'),
            ],
          ),
          const SizedBox(height: 30),
          _buildProfileOption(Icons.settings, 'Settings'),
          _buildProfileOption(Icons.equalizer, 'Audio Quality'),
          _buildProfileOption(Icons.lock, 'Privacy Policy'),
          _buildProfileOption(Icons.logout, 'Log Out', isDanger: true),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.pinkAccent)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, {bool isDanger = false}) {
    return Card(
      color: const Color(0xFF1E1E1E),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: isDanger ? Colors.redAccent : Colors.pinkAccent),
        title: Text(
          title,
          style: TextStyle(color: isDanger ? Colors.redAccent : Colors.white, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}
