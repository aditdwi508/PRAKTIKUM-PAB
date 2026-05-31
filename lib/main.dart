import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const TugasPabGabunganApp());
}

class TugasPabGabunganApp extends StatelessWidget {
  const TugasPabGabunganApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Praktikum & Aktivitas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade900, // Background luar gelap biar kayak mockup
      ),
      // MENGUNCI UKURAN APLIKASI SEUKURAN HP
      builder: (context, child) {
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 400, // Lebar maksimal mirip layar HP
            ),
            child: ClipRRect(
              // Biar sudutnya sedikit membulat seperti body HP beneran
              borderRadius: BorderRadius.circular(10), 
              child: child,
            ),
          ),
        );
      },
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeTab(),
    const MovieTab(),
    const ProfileTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.lightBlue, // SESUAI DESAIN BARU
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'Movie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TAB 1: HOME (Grid View Kotak-Kotak)
// ==========================================
class HomeTab extends StatelessWidget {
  const HomeTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade50,
      child: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 1.0, 
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// TAB 2: MOVIE 
// ==========================================
class MovieTab extends StatefulWidget {
  const MovieTab({Key? key}) : super(key: key);

  @override
  State<MovieTab> createState() => _MovieTabState();
}

class _MovieTabState extends State<MovieTab> {
  late VideoPlayerController _videoController;
  late AudioPlayer _audioPlayer;
  bool _isAudioPlaying = false; 

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.asset('images/vidio.mp4')
      ..initialize().then((_) {
        setState(() {}); 
      });

    _audioPlayer = AudioPlayer();
    _audioPlayer.onPlayerStateChanged.listen((PlayerState state) {
      if (mounted) {
        setState(() {
          _isAudioPlaying = state == PlayerState.playing;
        });
      }
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade50,
      child: Center( 
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                '1. Pemutar Video',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              
              Container(
                height: 200, 
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _videoController.value.isInitialized
                      ? AspectRatio(
                          aspectRatio: _videoController.value.aspectRatio,
                          child: VideoPlayer(_videoController),
                        )
                      : const Center(child: CircularProgressIndicator()),
                ),
              ),
                  
              const SizedBox(height: 12),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _videoController.value.isPlaying
                            ? _videoController.pause()
                            : _videoController.play();
                      });
                    },
                    icon: Icon(
                      _videoController.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                    label: Text(_videoController.value.isPlaying ? 'Pause' : 'Play'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade50,
                      foregroundColor: Colors.deepPurple,
                      elevation: 1,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _videoController.pause(); 
                        _videoController.seekTo(Duration.zero); 
                      });
                    },
                    icon: const Icon(Icons.stop),
                    label: const Text('Stop'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade50,
                      foregroundColor: Colors.red.shade700,
                      elevation: 1,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    ),
                  ),
                ],
              ),

              const Divider(height: 30, thickness: 1.5),

              const Text(
                '2. Pemutar Audio (MP3)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      try {
                        if (_isAudioPlaying) {
                          await _audioPlayer.pause(); 
                        } else {
                          await _audioPlayer.setVolume(1.0);
                          await _audioPlayer.play(AssetSource('../images/music.mp3'));
                        }
                      } catch (e) {
                        print("Gagal memutar audio: $e");
                      }
                    },
                    icon: Icon(
                      _isAudioPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                    label: Text(_isAudioPlaying ? 'Pause' : 'Play'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade50, 
                      foregroundColor: Colors.deepPurple, 
                      elevation: 1, 
                      shape: const StadiumBorder(), 
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    ),
                  ),
                  const SizedBox(width: 8), 
                  ElevatedButton.icon(
                    onPressed: () async {
                      await _audioPlayer.stop(); 
                    },
                    icon: const Icon(Icons.stop),
                    label: const Text('Stop'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade50,
                      foregroundColor: Colors.red.shade700,
                      elevation: 1,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// TAB 3: PROFILE 
// ==========================================
class ProfileTab extends StatelessWidget {
  const ProfileTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Latar Belakang Lengkung (Atas)
          Positioned(
            top: -150,
            left: -100,
            right: -100,
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.blue.shade50, 
                shape: BoxShape.circle,
              ),
            ),
          ),
          
          // Latar Belakang Lengkung (Bawah)
          Positioned(
            bottom: -150,
            left: -100,
            right: -100,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Konten Utama
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 30),
                
                // Foto Profil Bulat
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300, width: 1.5),
                    color: Colors.white,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: ClipOval(
                    child: Image.asset(
                      'images/foto.jpeg',
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 90,
                          height: 90,
                          color: Colors.grey.shade100,
                          child: const Icon(Icons.person_outline, size: 50, color: Colors.lightBlue),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                
                // List Data 
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView(
                      physics: const NeverScrollableScrollPhysics(), 
                      children: [
                        const Divider(height: 1, thickness: 1),
                        _buildInfoRow(Icons.person_outline, 'PAB 2026'),
                        
                        const Divider(height: 1, thickness: 1),
                        _buildInfoRow(Icons.phone_in_talk_outlined, '1462300150'), 
                        
                        const Divider(height: 1, thickness: 1),
                        _buildInfoRow(null, 'aditya@gmail.com'), 
                        
                        const Divider(height: 1, thickness: 1),
                        _buildInfoRow(Icons.location_on_outlined, 'Surabaya'),
                        
                        const Divider(height: 1, thickness: 1),
                        _buildInfoRow(Icons.camera_alt_outlined, 'aditya_multimedia'),
                        
                        const Divider(height: 1, thickness: 1),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData? icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
      child: Row(
        children: [
          icon != null 
              ? Icon(icon, color: Colors.lightBlue, size: 26)
              : const SizedBox(width: 26), 
          
          const SizedBox(width: 25), 
          
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}