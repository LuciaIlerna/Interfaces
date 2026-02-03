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
      title: 'HeartCharge Login',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

// --- PANTALLA DE LOGIN (ÚNICA) ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Icono de volver estático
        leading: const Icon(Icons.arrow_back, color: Colors.white),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const Text(
                    'Usuario',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Icono de perfil circular
                  const Icon(
                    Icons.account_circle_outlined,
                    size: 140,
                    color: Colors.white10,
                  ),

                  const SizedBox(height: 40),

                  // Campo Nombre de Usuario
                  _buildLabel('Nombre de usuario'),
                  _buildTextField(hint: 'Introduce tu nombre de usuario'),

                  const SizedBox(height: 20),

                  // Campo Contraseña
                  _buildLabel('Contraseña'),
                  _buildTextField(
                    hint: 'Introduce la contraseña',
                    isPassword: true,
                    obscureText: _obscurePassword,
                    toggleVisibility: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                  ),

                  const SizedBox(height: 15),

                  // Checkbox Recordar y Link de Olvido
                  Row(
                    children: [
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Checkbox(
                          value: _rememberMe,
                          onChanged: (val) => setState(() => _rememberMe = val!),
                          activeColor: const Color(0xFF6C63FF),
                          side: const BorderSide(color: Colors.white54),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('Recordar', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        child: const Text(
                          '¿Has olvidado tu contraseña?',
                          style: TextStyle(color: Colors.white38, fontSize: 12),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Botón Inicio de Sesión
                  _buildActionButton('Inicio de sesión', const Color(0xFF6C63FF)),

                  const SizedBox(height: 15),

                  // Botón Regístrate (Estilo secundario)
                  _buildActionButton('Regístrate', Colors.white.withOpacity(0.1)),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget para etiquetas de campos
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
    );
  }

  // Widget para campos de texto personalizados
  Widget _buildTextField({
    required String hint,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? toggleVisibility
  }) {
    return TextField(
      obscureText: isPassword ? obscureText : false,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: Colors.white38,
            size: 20,
          ),
          onPressed: toggleVisibility,
        )
            : null,
      ),
    );
  }

  // Widget para botones de acción redondeados
  Widget _buildActionButton(String text, Color color) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}