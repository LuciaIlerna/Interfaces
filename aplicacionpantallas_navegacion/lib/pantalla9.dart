import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- APP PRINCIPAL ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HeartCharge Edit Image',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        useMaterial3: true,
      ),
      home: const EditProfileImageScreen(),
    );
  }
}

// --- PANTALLA DE EDICIÓN (ÚNICA) ---
class EditProfileImageScreen extends StatefulWidget {
  const EditProfileImageScreen({super.key});

  @override
  State<EditProfileImageScreen> createState() => _EditProfileImageScreenState();
}

class _EditProfileImageScreenState extends State<EditProfileImageScreen> {
  // Ruta inicial de la imagen
  String _currentImagePath = 'images/profile_banner.png';

  void _pickImage() {
    // Lógica para abrir la galería (simulada)
    print('Abriendo galería del dispositivo...');
    // Aquí es donde usarías el paquete image_picker en un proyecto real
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Icono de volver estático (sin navegación activa)
        leading: const Icon(Icons.arrow_back, color: Colors.white),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                const Spacer(),

                // Vista previa de la imagen con bordes muy redondeados
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AspectRatio(
                    aspectRatio: 1, // Mantiene la forma cuadrada
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(35),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 25,
                            offset: const Offset(0, 12),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(35),
                        child: Image.asset(
                          _currentImagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: Colors.white.withOpacity(0.05),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image_outlined, size: 80, color: Colors.white24),
                                SizedBox(height: 10),
                                Text('Sin imagen seleccionada', style: TextStyle(color: Colors.white24)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                // Botón principal "Abrir galería"
                SizedBox(
                  width: 220,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _pickImage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF), // Violeta HeartCharge
                      foregroundColor: Colors.white,
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Abrir galería',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: 0.5
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}