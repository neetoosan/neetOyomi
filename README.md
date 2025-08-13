# NeetOyomi 📚🎬

> A comprehensive Flutter-based anime and manga reader/viewer app with streaming, library management, and tracking features.

**NeetOyomi** is inspired by Aniyomi and built with modern Flutter architecture, offering a seamless experience for anime and manga enthusiasts across multiple platforms.

## ✨ Features

### 🎬 Anime Features
- **Streaming**: Watch anime episodes with built-in video player
- **Episode Tracking**: Keep track of your viewing progress
- **Quality Selection**: Choose from multiple video qualities
- **Offline Viewing**: Download episodes for offline consumption
- **Background Playback**: Continue audio playback in the background

### 📖 Manga Features
- **Reading Interface**: Optimized manga reader with smooth navigation
- **Multiple Reading Modes**: Vertical scroll, horizontal paging, and more
- **Chapter Downloads**: Download chapters for offline reading
- **Progress Tracking**: Automatic bookmark and reading progress
- **Image Optimization**: Cached images for faster loading

### 🔍 Discovery & Browse
- **Source Integration**: Multiple anime and manga sources
- **Advanced Search**: Filter by genre, year, status, and more
- **Trending & Popular**: Discover new content through curated lists
- **Recommendations**: Get personalized content suggestions

### 📚 Library Management
- **Personal Library**: Organize your anime and manga collection
- **Categories**: Create custom categories and tags
- **Progress Sync**: Automatic progress synchronization
- **Statistics**: View detailed reading/watching statistics

### 🎨 User Experience
- **Material Design 3**: Modern UI with dynamic theming
- **Dark/Light Themes**: Automatic theme switching based on system preferences
- **Customizable Interface**: Personalize your viewing experience
- **Cross-Platform**: Supports Android, iOS, and Web

## 🏗️ Architecture

NeetOyomi follows clean architecture principles with:

- **State Management**: Riverpod for reactive state management
- **Navigation**: GoRouter for declarative routing
- **Local Storage**: Hive and SQLite for efficient data persistence
- **Networking**: Dio with Retrofit for API communications
- **Dependency Injection**: Provider pattern with Riverpod

### 📁 Project Structure

```
lib/
├── src/
│   ├── core/
│   │   ├── providers/     # Global providers
│   │   ├── services/      # Core services
│   │   ├── theme/         # App theming
│   │   └── utils/         # Utilities and helpers
│   └── features/
│       ├── anime/         # Anime-related features
│       ├── browse/        # Content discovery
│       ├── home/          # Home dashboard
│       ├── library/       # Library management
│       ├── manga/         # Manga-related features
│       ├── more/          # Settings and more
│       ├── player/        # Video player
│       └── reader/        # Manga reader
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.13.0)
- Dart SDK (>=3.8.1)
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/neetoyomi.git
   cd neetoyomi
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### 🔧 Development Setup

1. **Code Generation**: Run code generation for JSON serialization, Riverpod, and Retrofit
   ```bash
   flutter packages pub run build_runner watch --delete-conflicting-outputs
   ```

2. **Testing**: Run tests
   ```bash
   flutter test
   ```

3. **Linting**: Check code quality
   ```bash
   flutter analyze
   ```

## 🛠️ Built With

### Core Dependencies
- **[Flutter](https://flutter.dev/)** - UI toolkit
- **[Riverpod](https://riverpod.dev/)** - State management
- **[GoRouter](https://pub.dev/packages/go_router)** - Declarative routing
- **[Dio](https://pub.dev/packages/dio)** - HTTP client
- **[Hive](https://pub.dev/packages/hive)** - Fast local database

### Media & UI
- **[Chewie](https://pub.dev/packages/chewie)** - Video player
- **[Cached Network Image](https://pub.dev/packages/cached_network_image)** - Image caching
- **[Dynamic Color](https://pub.dev/packages/dynamic_color)** - Material You theming
- **[Flutter Animate](https://pub.dev/packages/flutter_animate)** - Animations

### Storage & Persistence
- **[Drift](https://pub.dev/packages/drift)** - SQLite ORM
- **[Shared Preferences](https://pub.dev/packages/shared_preferences)** - Key-value storage
- **[Path Provider](https://pub.dev/packages/path_provider)** - File system paths

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (11.0+)
- ✅ Web
- 🚧 Windows (In development)
- 🚧 macOS (In development)
- 🚧 Linux (In development)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

### Development Guidelines

1. Follow the existing code style and architecture
2. Write tests for new features
3. Update documentation as needed
4. Use conventional commit messages

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- Inspired by [Aniyomi](https://aniyomi.org/)
- Built with [Flutter](https://flutter.dev/)
- UI design follows [Material Design 3](https://m3.material.io/) guidelines

## 📞 Support

If you have any questions or issues, please:

1. Check the [Issues](https://github.com/yourusername/neetoyomi/issues) page
2. Create a new issue if your problem isn't already reported
3. Provide detailed information about your environment and the issue

---

**⭐ Star this repository if you find it helpful!**
