import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- MODELO DE DATOS ---
class ChatEntry {
  final String name;
  final String message;
  final String time;
  final int unreadCount;
  final String? currentlyListening;

  ChatEntry({
    required this.name,
    required this.message,
    required this.time,
    this.unreadCount = 0,
    this.currentlyListening,
  });
}

// --- APP PRINCIPAL ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HeartCharge Chats',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E), // Fondo oscuro coherente
        useMaterial3: true,
      ),
      // Cargamos directamente la pantalla de Chats
      home: const ChatsScreen(),
    );
  }
}

// --- PANTALLA DE CHATS (ÚNICA) ---
class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos de ejemplo para poblar la lista
    final List<ChatEntry> chats = [
      ChatEntry(name: 'Sofía', message: 'Escucha este temazo', time: '16:00', unreadCount: 1, currentlyListening: 'Espresso - Sabrina Carpenter'),
      ChatEntry(name: 'Laura', message: 'Sí, salió ayer', time: '15:45', unreadCount: 2, currentlyListening: 'Golden - Huntrix'),
      ChatEntry(name: 'Marcos', message: 'Es una canción muy triste', time: 'Ayer'),
      ChatEntry(name: 'Clara', message: 'Podría estar todo el día esc...', time: 'Jueves'),
      ChatEntry(name: 'Juan', message: 'El sábado sale una canción de...', time: 'Miércoles'),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                // Cabecera: Título "Chats"
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 25.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Chats',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                // Barra de Búsqueda
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar amigos...',
                      hintStyle: const TextStyle(color: Colors.white38),
                      prefixIcon: const Icon(Icons.search, color: Colors.white54),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.08),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Lista de Conversaciones
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: chats.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => _buildChatTile(chats[index]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      // Botón flotante para nuevo chat (típico en esta pantalla)
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF8B5CF6),
        child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
      ),
    );
  }

  // Widget para cada fila de chat
  Widget _buildChatTile(ChatEntry chat) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // Avatar del usuario
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white10,
            child: const Icon(Icons.person, color: Colors.white54, size: 30),
          ),

          const SizedBox(width: 15),

          // Información del chat (Nombre, Mensaje, Música)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      chat.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    if (chat.currentlyListening != null) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.music_note, size: 14, color: Color(0xFF8B5CF6)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          chat.currentlyListening!,
                          style: const TextStyle(fontSize: 11, color: Colors.white54),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ]
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  chat.message,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),

          // Hora y contador de no leídos
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                chat.time,
                style: const TextStyle(fontSize: 11, color: Colors.white38),
              ),
              const SizedBox(height: 8),
              if (chat.unreadCount > 0)
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: const BoxDecoration(
                    color: Colors.green, // Estilo de notificación verde
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    chat.unreadCount.toString(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )
              else
                const SizedBox(height: 24), // Espaciador para mantener el alineamiento
            ],
          ),
        ],
      ),
    );
  }
}