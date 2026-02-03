import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- MODELOS DE DATOS ---
class Song {
  final String title;
  final String artist;
  final String image;
  Song({required this.title, required this.artist, required this.image});
}

class Message {
  final String text;
  final String sender; // 'me' o 'other'
  final String time;
  final Song? sharedSong;

  Message({required this.text, required this.sender, required this.time, this.sharedSong});
}

// --- APP PRINCIPAL ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HeartCharge Chat',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0B1E),
        useMaterial3: true,
      ),
      // Cargamos directamente el detalle del chat
      home: const ChatDetailScreen(),
    );
  }
}

// --- PANTALLA DE CONVERSACIÓN (DETALLE) ---
class ChatDetailScreen extends StatelessWidget {
  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos simulados de la conversación
    final List<Message> messages = [
      Message(
        text: 'Escucha este temazo',
        sender: 'other',
        time: '16:00',
        sharedSong: Song(title: 'The Fate of Ophelia', artist: 'Taylor Swift', image: 'images/taylor.png'),
      ),
      Message(text: '¡Sí! Llevo unas semanas escuchándola, es súper popular en la radio!', sender: 'me', time: '16:10'),
      Message(text: 'La verdad es que está muy guay!', sender: 'me', time: '16:12'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF141226),
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.white), // Icono estático
        title: Row(
          children: [
            Stack(
              children: [
                const CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white10,
                    child: Icon(Icons.person, color: Colors.white54)
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF141226), width: 1.5)
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sofía', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('En línea', style: TextStyle(fontSize: 11, color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Botón Iniciar escucha conjunta
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.headset, size: 18),
              label: const Text('Iniciar escucha conjunta'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
            ),
          ),

          // Lista de mensajes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: messages.length,
              itemBuilder: (context, index) => _buildMessageBubble(messages[index]),
            ),
          ),

          // Campo de texto inferior
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message msg) {
    bool isMe = msg.sender == 'me';
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              if (!isMe) const CircleAvatar(radius: 12, backgroundColor: Colors.white10, child: Icon(Icons.person, size: 12)),
              const SizedBox(width: 8),
              Text(isMe ? 'Tú' : 'Sofía', style: const TextStyle(fontSize: 11, color: Colors.white38)),
              const SizedBox(width: 10),
              Text(msg.time, style: const TextStyle(fontSize: 11, color: Colors.white38)),
            ],
          ),
          const SizedBox(height: 8),

          // Si el mensaje incluye una canción compartida
          if (msg.sharedSong != null) _buildSharedSongCard(msg.sharedSong!),

          // Burbuja de texto
          if (msg.text.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              constraints: const BoxConstraints(maxWidth: 280),
              decoration: BoxDecoration(
                color: isMe ? const Color(0xFF6C63FF) : Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isMe ? 20 : 0),
                  bottomRight: Radius.circular(isMe ? 0 : 20),
                ),
              ),
              child: Text(msg.text, style: const TextStyle(fontSize: 14, color: Colors.white)),
            ),
        ],
      ),
    );
  }

  Widget _buildSharedSongCard(Song song) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      width: 260,
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white10)
      ),
      child: Row(
        children: [
          Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8)
              ),
              child: const Icon(Icons.music_note, color: Color(0xFF6C63FF))
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(song.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), overflow: TextOverflow.ellipsis),
                Text(song.artist, style: const TextStyle(color: Colors.white54, fontSize: 11)),
              ],
            ),
          ),
          const Icon(Icons.play_circle_fill, size: 32, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          color: Color(0xFF141226),
          border: Border(top: BorderSide(color: Colors.white10))
      ),
      child: Row(
        children: [
          const Icon(Icons.add_circle_outline, color: Colors.white54),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Escribe un mensaje...',
                  hintStyle: TextStyle(color: Colors.white24, fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
              backgroundColor: Color(0xFF6C63FF),
              radius: 22,
              child: Icon(Icons.send, color: Colors.white, size: 20)
          ),
        ],
      ),
    );
  }
}