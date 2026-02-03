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
        // Color oscuro profesional basado en tu imagen
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  // Función para manejar el inicio de la app
  void _startApp(BuildContext context) {
    print("¡Pantalla pulsada! Iniciando aplicación...");
    // Aquí podrías usar Navigator.push para ir a la siguiente pantalla
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // GestureDetector envuelve todo para que cualquier toque active la función
      body: GestureDetector(
        onTap: () => _startApp(context),
        behavior: HitTestBehavior.opaque, // Importante: detecta toques en zonas vacías
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Stack(
              children: [
                // Capa de fondo invisible para asegurar el clic en toda el área
                const SizedBox.expand(),

                SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),

                      // Título
                      const Text(
                        'HeartCharge',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),

                      const Spacer(),

                      // Logo Central con resplandor
                      _buildLogo(),

                      const Spacer(),

                      // Indicador visual sutil (Opcional, ayuda a la UX)
                      const Text(
                        'Toca en cualquier lugar para empezar',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withOpacity(0.15),
            blurRadius: 60,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Image.asset(
        'images/heartcharge.png',
        width: 250,
        fit: BoxFit.contain,
        // Por si la imagen no carga, ponemos un corazón de respaldo
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.favorite,
          size: 150,
          color: Colors.purpleAccent,
        ),
      ),
    );
  }
}