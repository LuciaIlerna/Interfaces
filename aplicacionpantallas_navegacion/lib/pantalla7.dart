import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- MODELOS DE DATOS ---
class UserProfile {
  final String name;
  final String username;
  final String avatarUrl;
  final int followers;
  final int following;
  final int friends;
  final List<Artist> favoriteArtists;

  UserProfile({
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.followers,
    required this.following,
    required this.friends,
    required this.favoriteArtists,
  });
}

class Artist {
  final String name;
  final String image;
  Artist({required this.name, required this.image});
}

// --- APP PRINCIPAL ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HeartCharge Profile',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

// --- PANTALLA DE PERFIL (ÚNICA) ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos de perfil estáticos
    final myProfile = UserProfile(
      name: 'Luu_04',
      username: '@luu_0404',
      avatarUrl: 'images/avatar_profile.png',
      followers: 6,
      following: 15,
      friends: 5,
      favoriteArtists: [
        Artist(name: 'Sabrina Carpenter', image: 'images/sabrina.png'),
        Artist(name: 'Olivia Rodrigo', image: 'images/olivia.png'),
      ],
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Header: Título y Ajustes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Perfil',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.settings_outlined, size: 28),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Avatar con indicador Online
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white10,
                    child: ClipOval(
                      child: Image.asset(
                        myProfile.avatarUrl,
                        fit: BoxFit.cover,
                        width: 120,
                        height: 120,
                        errorBuilder: (c, e, s) => const Icon(Icons.person, size: 70, color: Colors.white24),
                      ),
                    ),
                  ),
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF0D0B1E), width: 3),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Nombre y @Usuario
              Text(
                myProfile.name,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                myProfile.username,
                style: const TextStyle(fontSize: 14, color: Colors.white38),
              ),

              const SizedBox(height: 25),

              // Botón Editar Imagen
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text(
                    'Editar imagen',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Grid de Estadísticas
              Row(
                children: [
                  _buildStatCard(myProfile.followers.toString(), 'Seguidores'),
                  const SizedBox(width: 15),
                  _buildStatCard(myProfile.following.toString(), 'Seguidos'),
                ],
              ),
              const SizedBox(height: 15),
              // Card de Amigos centrado o alineado a la izquierda
              Row(
                children: [
                  _buildStatCard(myProfile.friends.toString(), 'Amigos', isHalf: true),
                ],
              ),

              const SizedBox(height: 40),

              // Artistas Favoritos
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Artistas favoritos',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: myProfile.favoriteArtists.map((artist) => Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        artist.image,
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          width: 150, height: 150, color: Colors.white10,
                          child: const Icon(Icons.star, color: Colors.white10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(artist.name, style: const TextStyle(fontSize: 13, color: Colors.white70)),
                  ],
                )).toList(),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para las tarjetas de estadísticas
  Widget _buildStatCard(String value, String label, {bool isHalf = false}) {
    return Expanded(
      flex: isHalf ? 0 : 1,
      child: Container(
        width: isHalf ? 160 : null,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.white38)),
          ],
        ),
      ),
    );
  }
}