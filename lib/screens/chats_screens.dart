import 'package:flutter/material.dart';
import '../models/chat.dart';
import '../widgets/chat_item.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WhatsApp'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          PopupMenuButton(itemBuilder: (context) => [
            const PopupMenuItem(child: Text('Nouveau groupe')),
            const PopupMenuItem(child: Text('Paramètres')),
          ]),
        ],
      ),
      body: ListView.builder(
        itemCount: dummyChats.length,
        itemBuilder: (ctx, index) => ChatItem(chat: dummyChats[index]),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: const Icon(Icons.chat, color: Colors.white),
        onPressed: () {},
      ),
    );
  }
}

// Données de test
final List<Chat> dummyChats = [
  Chat(
    id: '1',
    name: 'John Doe',
    lastMessage: 'Salut, ça va ?',
    time: '10:30',
    avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
    isOnline: true,
  ),
  Chat(
    id: '2',
    name: 'Jane Smith',
    lastMessage: 'À demain pour la réunion',
    time: '09:15',
    avatarUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
  ),
  // Ajoutez plus de chats ici...
];