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
      title: 'HeartCharge Register',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        useMaterial3: true,
      ),
      home: const RegisterScreen(),
    );
  }
}

// --- PANTALLA DE REGISTRO (ÚNICA) ---
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscurePassword = true;
  String _selectedGender = '';
  String _selectedMonth = 'Sep';
  String _selectedYear = '2025';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.white), // Estático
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
                    'Registro de usuario',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 35),

                  // Campos de entrada
                  _buildLabel('Nombre de usuario'),
                  _buildTextField(hint: 'Introduce tu nombre de usuario'),

                  const SizedBox(height: 20),

                  _buildLabel('Contraseña'),
                  _buildTextField(
                    hint: 'Introduce la contraseña',
                    isPassword: true,
                    obscureText: _obscurePassword,
                    toggleVisibility: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),

                  const SizedBox(height: 20),

                  _buildLabel('Teléfono'),
                  _buildTextField(hint: 'Número de teléfono', keyboardType: TextInputType.phone),

                  const SizedBox(height: 20),

                  // Selección de Género
                  _buildLabel('Género'),
                  Row(
                    children: [
                      _buildGenderOption('Hombre'),
                      const SizedBox(width: 30),
                      _buildGenderOption('Mujer'),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Fecha de nacimiento
                  _buildLabel('Fecha de nacimiento'),
                  Row(
                    children: [
                      Expanded(
                        child: _buildDropdown(
                            items: ['Sep', 'Oct', 'Nov', 'Dic'],
                            value: _selectedMonth,
                            onChanged: (v) => setState(() => _selectedMonth = v!)
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _buildDropdown(
                            items: ['2024', '2025', '2026'],
                            value: _selectedYear,
                            onChanged: (v) => setState(() => _selectedYear = v!)
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Caja de Captcha
                  _buildCaptcha(),

                  const SizedBox(height: 40),

                  // Botón Registrarse
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 0,
                      ),
                      child: const Text('Registrarse', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Widgets de construcción ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(width: 6),
            const Icon(Icons.info_outline, size: 14, color: Colors.white24),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({required String hint, bool isPassword = false, bool obscureText = false, VoidCallback? toggleVisibility, TextInputType? keyboardType}) {
    return TextField(
      obscureText: isPassword ? obscureText : false,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        suffixIcon: isPassword ? IconButton(icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility, color: Colors.white38, size: 20), onPressed: toggleVisibility) : null,
      ),
    );
  }

  Widget _buildGenderOption(String gender) {
    bool isSelected = _selectedGender == gender;
    return GestureDetector(
      onTap: () => setState(() => _selectedGender = gender),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? const Color(0xFF6C63FF) : Colors.white38, width: 2),
              color: isSelected ? const Color(0xFF6C63FF) : Colors.transparent,
            ),
            child: isSelected ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
          ),
          const SizedBox(width: 10),
          Text(gender, style: TextStyle(color: isSelected ? Colors.white : Colors.white54)),
        ],
      ),
    );
  }

  Widget _buildDropdown({required List<String> items, required String value, required Function(String?) onChanged}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 14)))).toList(),
          onChanged: onChanged,
          dropdownColor: const Color(0xFF141226),
        ),
      ),
    );
  }

  Widget _buildCaptcha() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Checkbox(
            value: false,
            onChanged: (v) {},
            side: const BorderSide(color: Colors.white38),
            activeColor: const Color(0xFF6C63FF),
          ),
          const Text('No soy un robot', style: TextStyle(fontSize: 14, color: Colors.white70)),
          const Spacer(),
          const Icon(Icons.refresh, color: Colors.white38, size: 20),
        ],
      ),
    );
  }
}