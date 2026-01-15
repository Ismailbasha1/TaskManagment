# ExamPr - Flutter Task Management App

A Flutter application for task management with local database storage.

## Features

- Task creation and management
- Local SQLite database storage
- Cross-platform support (Android, iOS, Web, Desktop)

## Getting Started

### Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd assignement2
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Dependencies

- `cupertino_icons`: iOS style icons
- `get`: State management and navigation
- `sqflite`: SQLite database for local storage
- `path`: File path utilities

## Project Structure

```
lib/
├── db/          # Database related files
├── models/      # Data models
├── provider/    # State management
├── main.dart    # App entry point
└── taskscreen.dart # Task management screen
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
