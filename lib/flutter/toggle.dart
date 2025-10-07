import 'package:flutter/material.dart';

void main() {
  runApp(const ToggleDemoApp());
}

class ToggleDemoApp extends StatelessWidget {
  const ToggleDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ToggleDemoPage(),
    );
  }
}

// Using a StatefulWidget because the switch's state needs to be managed.
class ToggleDemoPage extends StatefulWidget {
  const ToggleDemoPage({super.key});

  @override
  State<ToggleDemoPage> createState() => _ToggleDemoPageState();
}

class _ToggleDemoPageState extends State<ToggleDemoPage> {
  // A boolean variable to hold the current state of the switch.
  bool _isSwitchedOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(
        title: const Text('Toggle Demo'),
      ),
      body: Center(
        child: Column(
          // Center the children vertically within the Column.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // The Switch widget.
            Switch(
              value: _isSwitchedOn,
              onChanged: (value) {
                // setState rebuilds the widget to reflect the new state.
                setState(() {
                  _isSwitchedOn = value;
                });
              },
            ),
            const SizedBox(height: 20), // Adds some space between the widgets.
            // The Text widget that displays the state.
            Text(
              // Use a ternary operator to show "ON" or "OFF".
              _isSwitchedOn ? 'ON' : 'OFF',
              style: const TextStyle(
                fontSize: 28,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
