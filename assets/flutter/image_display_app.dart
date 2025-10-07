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
          title: Text("Image Display Example"),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Load image from assets
              Image.asset(
                'assets/images/image1.jpg',
                width: 150,
                height: 150,
              ),
              SizedBox(height: 20),

              // Load image from network
              Image.network(
                'https://images.unsplash.com/photo-1641430589592-71899ccfb388?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                width: 200,
                height: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
