import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Background Color Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Background Color Demo'),
          backgroundColor: Colors.teal[800],
        ),
        backgroundColor: Colors.teal, // Set custom background color
        body: const Center(
          child: Text(
            'Hello World',
            style: TextStyle(
              fontFamily: 'Arial',  // Set font to Arial
              color: Colors.white,  // White text color
              fontSize: 36,         // Font size 36
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
