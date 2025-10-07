// The main entry point for the Flutter application.
import 'package:flutter/material.dart';

// To run this file: flutter run -t lib/co3_q1_image_display.dart
void main() {
  runApp(const ImageDisplayApp());
}

/*
 * SETUP INSTRUCTIONS FOR LOCAL ASSET:
 *
 * 1. Create a folder named 'assets' in the root of your Flutter project
 * (at the same level as the 'lib' and 'pubspec.yaml' files).
 *
 * 2. Place an image inside this new 'assets' folder. For this example,
 * I'm assuming you've added a file named 'flutter_logo.png'.
 *
 * 3. Open your 'pubspec.yaml' file and add the 'assets' folder under the
 * 'flutter' section. See the 'pubspec_instructions.md' file for the exact code.
 */

class ImageDisplayApp extends StatelessWidget {
  const ImageDisplayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text('Image Display Demo'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: <Widget>[
              _buildImageCard(
                title: 'Image from Network',
                imageWidget: Image.network(
                  // This URL has been updated to use a different, more reliable
                  // placeholder image from a common service.
                  'https://picsum.photos/600/400',
                  // Show a loading indicator while the image is downloading.
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                  // Show a detailed error message if the image fails to load.
                  errorBuilder: (context, error, stackTrace) {
                    // This will print the error to the console for more in-depth debugging.
                    // Check your debug console (e.g., in VS Code or Android Studio)
                    // for the exact error message.
                    print('Image loading error: $error');
                    print('Stack trace: $stackTrace');

                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 50),
                          const SizedBox(height: 8),
                          Text(
                            'Failed to load network image.\nCheck the console for details.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.red[700]),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              _buildImageCard(
                title: 'Image from Local Assets',
                imageWidget: Image.asset(
                  // This path must match the one defined in pubspec.yaml.
                  'assets/luffy.jpg',
                  // Show an error icon if the asset is not found.
                  errorBuilder: (context, error, stackTrace) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error, color: Colors.red, size: 50),
                        const SizedBox(height: 8),
                        Text(
                          'Asset not found!\nCheck pubspec.yaml',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.red[700]),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to create a consistent card design for each image.
  Widget _buildImageCard({required String title, required Widget imageWidget}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias, // Clips the image to the card's rounded corners.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.black12,
            child: imageWidget,
          ),
        ],
      ),
    );
  }
}
