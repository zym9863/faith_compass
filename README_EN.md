# Faith Compass

[中文](README.md) | [English](README_EN.md)

A Flutter application that helps users explore and deepen their faith.

## Project Overview

Faith Compass is a personal faith growth assistant designed to help users deepen their understanding and practice of faith through daily recommended content, reflection journals, and personalized experiences. The application supports multiple types of faith, providing a rich content library and reflection tools.

## Main Features

- **Daily Recommendations**: Provides daily inspiration and recommended content based on the user's faith type
- **Content Library**: Browse, search, and bookmark various faith content
- **Reflection Journal**: Record personal reflections, emotions, and spiritual experiences
- **Personal Center**: Manage user information and preferences

## Project Structure

```
lib/
├── main.dart              # Application entry point
├── models/                # Data models
│   ├── content.dart       # Content model
│   ├── journal.dart       # Journal model
│   └── user.dart          # User model
├── providers/             # State management
│   ├── content_provider.dart
│   ├── journal_provider.dart
│   └── user_provider.dart
├── routes/                # Route management
│   └── app_routes.dart
├── screens/               # Screens
│   ├── home_screen.dart
│   ├── content_library_screen.dart
│   ├── journal_screen.dart
│   ├── profile_screen.dart
│   └── ...
├── services/              # Services
│   └── database_helper.dart
└── widgets/               # Reusable components
    └── ...
```

## Technology Stack

- Flutter SDK
- Provider (State Management)
- SQLite (Local Data Storage)
- Shared Preferences (User Settings)

## Installation and Usage

### Prerequisites

- Flutter SDK (^3.7.2)
- Dart SDK (^3.0.0)

### Installation Steps

1. Clone the repository

2. Install dependencies
   ```
   flutter pub get
   ```

3. Run the application
   ```
   flutter run
   ```

## Development Guide

For more information on Flutter development, please refer to the following resources:

- [Flutter Official Documentation](https://docs.flutter.dev/)
- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
