import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  final List<Map<String, String>> chats = const [
    {'name': 'Ada Nwosu', 'lastMsg': 'Thanks for the Riverpod tip!', 'time': 'Now', 'unread': '2'},
    {'name': 'Flutter Nigeria Group', 'lastMsg': 'New meetup announced in Lagos', 'time': '10:30 AM', 'unread': '5'},
    {'name': 'Emeka Dev', 'lastMsg': 'Can you review my PR?', 'time': 'Yesterday', 'unread': '0'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF009951),
        child: const Icon(Icons.edit),
        onPressed: () {},
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF009951),
              child: Text(chat['name']![0], style: const TextStyle(color: Colors.white)),
            ),
            title: Text(chat['name']!, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(chat['lastMsg']!),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(chat['time']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                if (chat['unread'] != '0')
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Color(0xFF009951), shape: CircleShape),
                    child: Text(chat['unread']!, style: const TextStyle(color: Colors.white, fontSize: 12)),
                  ),
              ],
            ),
            onTap: () => context.push('/chat/${chat['name']!.split(' ').first.toLowerCase()}'),
          );
        },
      ),
    );
  }
}