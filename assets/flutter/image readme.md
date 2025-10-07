project_name/
├── lib/
│ └── main.dart
├── assets/
│ └── images/
│ └── image1.jpg
├── pubspec.yaml
└── README.md



> 🧠 **Tip:** The `assets/images/` folder must be inside the main Flutter project directory.

---

## ⚙️ 1. Configure `pubspec.yaml`

Open the `pubspec.yaml` file and add (or uncomment) the following lines under the `flutter:` section:

```yaml
flutter:
  assets:
    - assets/images/image1.jpg


If you have multiple images in the folder, use this instead:

flutter:
  assets:
    - assets/images/


⚠️ Note:

Use 2 spaces for indentation (no tabs).

Ensure the file path and name exactly match the image in your folder.

📦 2. Get Dependencies

After editing pubspec.yaml, run this command in the terminal:

flutter pub get


This command updates the asset configuration for your project.

▶️ 3. Run the App

Use the following command to start your app:

flutter run