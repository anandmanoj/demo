import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ListView Example"),
          centerTitle: true,
        ),
        body: ListView(
          padding: EdgeInsets.all(10),
          children: [
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 1"),
              subtitle: Text("This is the first item"),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 2"),
              subtitle: Text("This is the second item"),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 3"),
              subtitle: Text("This is the third item"),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 4"),
              subtitle: Text("This is the fourth item"),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 5"),
              subtitle: Text("This is the fifth item"),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 6"),
              subtitle: Text("This is the sixth item"),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Item 7"),
              subtitle: Text("This is the seventh item"),
            ),
          ],
        ),
      ),
    );
  }
}
