# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a new Flutter project (first_flutter) with minimal setup. The app currently displays a blank white screen.

## Development Commands

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Run on specific platform
flutter run -d macos
flutter run -d ios
flutter run -d chrome

# Build for release
flutter build ios
flutter build apk

# Analyze code
flutter analyze

# Format code
flutter format .
```

## Project Structure

- `lib/main.dart` - Entry point with `MyApp` widget using `MaterialApp` and deep purple color scheme
- `pubspec.yaml` - Dependencies config (SDK: ^3.10.4)

## Configuration

- Uses `flutter_lints` for static analysis (see `analysis_options.yaml`)
- Material Design theme with `ColorScheme.fromSeed(seedColor: Colors.deepPurple)`
- Supports multiple platforms: iOS, Android, macOS, Windows, Linux, Web
