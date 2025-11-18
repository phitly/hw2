import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MessageBoardsScreen extends StatefulWidget {
  const MessageBoardsScreen({super.key});

  @override
  State<MessageBoardsScreen> createState() => _MessageBoardsScreenState();
}

class _MessageBoardsScreenState extends State<MessageBoardsScreen> {
  final List<Map<String, dynamic>> messageBoards = [
    {
      'name': 'General Discussion',
      'icon': Icons.chat_bubble_outline,
      'color': Colors.blue,
      'description': 'Talk about anything and everything',
    },
    {
      'name': 'Technology',
      'icon': Icons.computer,
      'color': Colors.purple,
      'description': 'Discuss the latest in tech',
    },
    {
      'name': 'Sports',
      'icon': Icons.sports_basketball,
      'color': Colors.orange,
      'description': 'All things sports',
    },
    {
      'name': 'Entertainment',
      'icon': Icons.movie,
      'color': Colors.red,
      'description': 'Movies, music, and more',
    },
    {
      'name': 'Gaming',
      'icon': Icons.sports_esports,
      'color': Colors.green,
      'description': 'Gaming news and discussions',
    },
    {
      'name': 'Food & Cooking',
      'icon': Icons.restaurant,
      'color': Colors.amber,
      'description': 'Share recipes and food experiences',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Message Boards'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.deepPurple.shade700,
                    Colors.deepPurple.shade300,
                  ],
                ),
              ),
              accountName: Text(user?.displayName ?? 'User'),
              accountEmail: Text(user?.email ?? ''),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  (user?.email?.substring(0, 1).toUpperCase() ?? 'U'),
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.forum),
              title: const Text('Message Boards'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settings');
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: messageBoards.length,
        itemBuilder: (context, index) {
          final board = messageBoards[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: board['color'].withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  board['icon'],
                  size: 32,
                  color: board['color'],
                ),
              ),
              title: Text(
                board['name'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                board['description'],
                style: const TextStyle(color: Colors.grey),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/chat',
                  arguments: board['name'],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
