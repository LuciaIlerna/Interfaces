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
      title: 'HeartCharge Player',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E), // Fondo oscuro original
        useMaterial3: true,
      ),
      // Al iniciar, cargamos directamente el reproductor
      home: const PlayerScreen(),
    );
  }
}

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos los datos de la canción aquí directamente
    const String songTitle = 'Manchild';
    const String songArtist = 'Sabrina Carpenter';
    // TODO: Asegúrate de tener esta imagen en tu carpeta images/
    const String songImage = 'images/manchild.png';

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // CABECERA (Flecha abajo y título)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.keyboard_arrow_down, size: 30, color: Colors.white),
                      const Text(
                        'En reproducción',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(width: 48), // Espacio para centrar el texto
                    ],
                  ),
                  const Spacer(flex: 2),

                  // IMAGEN DEL ÁLBUM
                  SizedBox(
                    width: double.infinity,
                    child: AspectRatio(
                      aspectRatio: 1 / 1,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white10,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            )
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(
                            songImage,
                            fit: BoxFit.cover,
                            // Si la imagen no carga, muestra un icono de música
                            errorBuilder: (c, e, s) => const Icon(Icons.music_note, size: 100, color: Colors.white24),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),

                  // INFORMACIÓN DE LA CANCIÓN Y FAVORITO
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              songTitle,
                              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                            const Text(
                              songArtist,
                              style: TextStyle(fontSize: 18, color: Colors.white54),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.favorite, color: Colors.red, size: 32),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // BARRA DE PROGRESO (SLIDER)
                  const LinearProgressIndicator(
                    value: 0.4,
                    color: Color(0xFF8B5CF6), // Color violeta
                    backgroundColor: Colors.white10,
                    minHeight: 4,
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('1:20', style: TextStyle(color: Colors.white54, fontSize: 12)),
                      Text('3:55', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // CONTROLES DE REPRODUCCIÓN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Icon(Icons.shuffle, color: Colors.white54),
                      const Icon(Icons.skip_previous, size: 45),
                      // Botón Play/Pause
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: const BoxDecoration(
                          color: Color(0xFF6C63FF), // Color violeta principal
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.pause, size: 35, color: Colors.white),
                      ),
                      const Icon(Icons.skip_next, size: 45),
                      const Icon(Icons.repeat, color: Colors.white54),
                    ],
                  ),
                  const Spacer(flex: 2),

                  // BOTÓN SOCIAL
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.group, size: 20),
                        SizedBox(width: 10),
                        Text(
                          'Escuchar en compañía',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}