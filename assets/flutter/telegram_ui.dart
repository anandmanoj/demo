import 'package:flutter/material.dart';

void main() {
  runApp(TelegramUI());
}

class TelegramUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Telegram", style: TextStyle(color: Colors.white)),
          actions: [
            IconButton(
              icon: Icon(Icons.search, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
        body: ListView(
          children: [
            chatTile("Alice", "Hey, how are you?", "10:30 AM", "A"),
            chatTile("Bob", "Let’s meet tomorrow.", "09:45 AM", "B"),
            chatTile("Charlie", "Check this out!", "Yesterday", "C"),
            chatTile("David", "Okay, noted.", "Yesterday", "D"),
            chatTile("Emma", "See you soon!", "Mon", "E"),
            chatTile("Frank", "Typing...", "Sun", "F"),
            chatTile("Grace", "Good night!", "Sat", "G"),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          child: Icon(Icons.edit, color: Colors.white),
          onPressed: () {},
        ),
      ),
    );
  }

  // Widget for each chat item
  Widget chatTile(String name, String message, String time, String avatarText) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade300,
        child: Text(avatarText, style: TextStyle(color: Colors.white)),
      ),
      title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(message),
      trailing: Text(time, style: TextStyle(color: Colors.grey, fontSize: 12)),
    );
  }
}
