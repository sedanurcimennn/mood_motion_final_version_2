import 'package:flutter/material.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample dummy post data
    final List<Map<String, String>> posts = [
      {'user': 'Jane Doe', 'content': 'Feeling happy today! 😊'},
      {'user': 'Alex Smith', 'content': 'Stressed but motivated. 😤'},
      {'user': 'Emily Rose', 'content': 'Enjoying some peaceful time 🌸'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood Feed'),
        centerTitle: true,
        backgroundColor: const Color(0xFFc82758),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFf8b8d3),
                child: Text(
                  post['user']![0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(post['user']!),
              subtitle: Text(post['content']!),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFc82758),
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.pushNamed(context, '/createPost');
        },
      ),
    );
  }
}
