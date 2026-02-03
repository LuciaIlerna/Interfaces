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
      title: 'HeartCharge',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E), // Fondo azul noche
        useMaterial3: true,
      ),
      home: const MusicListScreen(),
    );
  }
}

class MusicListScreen extends StatelessWidget {
  const MusicListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500), // Escalabilidad para Web
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              children: [
                // Título superior
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    'Lista de canciones',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),

                // Bloque de Lista de Canciones
                _buildSongGroup([
                  _SongItem(title: 'Manchild', artist: 'Sabrina Carpenter', isFavorite: true),
                  _SongItem(title: 'Greedy', artist: 'Tate McRae', isFavorite: false),
                  _SongItem(title: 'Vampire', artist: 'Olivia Rodrigo', isFavorite: false),
                  _SongItem(title: 'SUPERESTRELLA', artist: 'Aitana', isFavorite: false),
                  _SongItem(title: 'Golden', artist: 'Huntrix', isFavorite: false),
                ]),

                const SizedBox(height: 40),

                // Título sección Favoritas
                const Text(
                  'Favoritas',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),

                const SizedBox(height: 20),

                // Bloque de Favoritas
                _buildSongGroup([
                  _SongItem(title: 'Manchild', artist: 'Sabrina Carpenter', isFavorite: true),
                  _SongItem(title: 'Gabriela', artist: 'KATSEYE', isFavorite: true),
                  _SongItem(title: 'Gravity', artist: 'Hazbin Hotel', isFavorite: true),
                ]),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _CustomBottomNav(),
    );
  }

  // Contenedor estético para agrupar las canciones
  Widget _buildSongGroup(List<Widget> songs) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(children: songs),
    );
  }
}

// Widget individual para cada canción
class _SongItem extends StatelessWidget {
  final String title;
  final String artist;
  final bool isFavorite;

  const _SongItem({
    required this.title,
    required this.artist,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          // Imagen de portada (Placeholder)
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.music_note, color: Colors.white24),
          ),
          const SizedBox(width: 15),

          // Textos de canción y artista
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  artist,
                  style: const TextStyle(color: Colors.white54, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Icono Compartir
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white70),
            onPressed: () {},
          ),

          // Icono Favorito (Corazón)
          Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.white70,
            size: 28,
          ),
        ],
      ),
    );
  }
}

// Barra de navegación inferior persistente
class _CustomBottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      decoration: const BoxDecoration(
        color: Color(0xFF141226),
        border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(icon: const Icon(Icons.home_outlined, size: 30), onPressed: () {}),
          // El icono de música está resaltado (color diferente o sólido)
          IconButton(icon: const Icon(Icons.music_note, size: 35, color: Color(0xFF8B5CF6)), onPressed: () {}),
          IconButton(icon: const Icon(Icons.chat_bubble_outline, size: 28), onPressed: () {}),
          IconButton(icon: const Icon(Icons.person_outline, size: 32), onPressed: () {}),
        ],
      ),
    );
  }
}