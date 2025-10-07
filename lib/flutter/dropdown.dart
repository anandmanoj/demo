import 'package:flutter/material.dart';

// The main entry point for Question 4.
void main() {
  runApp(const DropdownDemoApp());
}

class DropdownDemoApp extends StatelessWidget {
  const DropdownDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DropdownDemoPage(),
    );
  }
}

// Using a StatefulWidget to manage the state of the selected dropdown item.
class DropdownDemoPage extends StatefulWidget {
  const DropdownDemoPage({super.key});

  @override
  State<DropdownDemoPage> createState() => _DropdownDemoPageState();
}

class _DropdownDemoPageState extends State<DropdownDemoPage> {
  // The list of options for the dropdown.
  final List<String> _options = ['Option 1', 'Option 2', 'Option 3'];
  // A variable to hold the currently selected value.
  // It's initialized to the first item in the list.
  String _selectedOption = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(
        title: const Text('Dropdown Demo'),
      ),
      // Use a Container to add padding around the content.
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // DropdownButton needs a type, in this case, String.
              Container(
                // Add a white background to the dropdown for better visibility.
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: DropdownButton<String>(
                  value: _selectedOption,
                  // The onChanged callback is where you update the state.
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedOption = newValue!;
                    });
                  },
                  // Create a DropdownMenuItem for each option in the list.
                  items: _options.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20), // Adds space.
              // Display the selected option.
              Text(
                'Selected: $_selectedOption',
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}