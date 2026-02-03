import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        useMaterial3: true,
      ),
      home: const MainMenuScreen(),
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500), // Escalabilidad Web
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Cabecera: Título y Perfil
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Menú principal',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    Column(
                      children: [
                        const Icon(Icons.account_circle_outlined, size: 30),
                        Text('Lucía', style: TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Buscador
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar canciones...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Sección: Sigue escuchando
                const _SectionTitle(title: 'Sigue escuchando'),
                const SizedBox(height: 15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _CompactPlayerCard(
                        title: 'Manchild',
                        artist: 'Sabrina Carpenter',
                        color: Colors.purple.withOpacity(0.3),
                      ),
                      const SizedBox(width: 15),
                      _CompactPlayerCard(
                        title: 'Vampire',
                        artist: 'Olivia Rodrigo',
                        color: Colors.blue.withOpacity(0.3),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Sección: Tendencias
                const _SectionTitle(title: 'Tendencias'),
                const SizedBox(height: 15),
                _TrendingList(),

                const SizedBox(height: 30),

                // Sección: Podrían gustarte
                const _SectionTitle(title: 'Podrían gustarte'),
                const SizedBox(height: 15),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ArtistCard(name: 'Taylor Swift'),
                    _ArtistCard(name: 'Dua Lipa'),
                  ],
                ),
                const SizedBox(height: 100), // Espacio para la barra inferior
              ],
            ),
          ),
        ),
      ),
      // Barra de navegación inferior
      bottomNavigationBar: _CustomBottomNav(),
    );
  }
}

// --- Componentes Reutilizables ---

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

class _CompactPlayerCard extends StatelessWidget {
  final String title;
  final String artist;
  final Color color;

  const _CompactPlayerCard({required this.title, required this.artist, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.music_note),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(artist, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendingList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _TrendingItem(title: 'The Fate of Ophelia', artist: 'Taylor Swift'),
          const Divider(height: 1, indent: 20, endIndent: 20, color: Colors.white10),
          _TrendingItem(title: 'Training Season', artist: 'Dua Lipa'),
          const Divider(height: 1, indent: 20, endIndent: 20, color: Colors.white10),
          _TrendingItem(title: 'Berghain', artist: 'Rosalía'),
        ],
      ),
    );
  }
}

class _TrendingItem extends StatelessWidget {
  final String title;
  final String artist;
  const _TrendingItem({required this.title, required this.artist});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 45, height: 45, color: Colors.grey[800], child: const Icon(Icons.image)),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: Text(artist, style: const TextStyle(fontSize: 12, color: Colors.white54)),
      trailing: const Icon(Icons.play_circle_fill, color: Colors.white, size: 30),
    );
  }
}

class _ArtistCard extends StatelessWidget {
  final String name;
  const _ArtistCard({required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 60, backgroundColor: Colors.grey[800]),
        const SizedBox(height: 8),
        Text(name, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

class _CustomBottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: Color(0xFF141226),
        border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(Icons.home_filled, color: Colors.white, size: 30),
          Icon(Icons.music_note_outlined, color: Colors.white54, size: 30),
          Icon(Icons.chat_bubble_outline, color: Colors.white54, size: 30),
          Icon(Icons.person_outline, color: Colors.white54, size: 30),
        ],
      ),
    );
  }
}