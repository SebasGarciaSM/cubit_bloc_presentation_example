# Cubit & BLoC Presentation Example

A comprehensive Flutter project demonstrating the implementation of state management using **Cubit** combined with **BLoC Presentation** pattern.

## Project Overview

This project serves as a practical guide to understanding and implementing the Cubit design pattern within a Flutter application, with special focus on integrating the BLoC Presentation layer for handling one-time events separately from state management.

The example implements a login screen that showcases:
- State management using Cubit
- One-time event handling via BLoC Presentation
- Clean separation of concerns between business logic and UI
- Proper handling of loading, success, and error states
- Navigation based on one-time presentation events

## Architecture Pattern

The project follows a layered architecture:

- **Presentation Layer**: UI components (LoginPage, HomePage) and presentation-specific logic (LoginCubit)
- **Data Layer**: Repository pattern for data access and business operations (AuthRepository)
- **State Management**: Cubit for reactive state and BLocPresentationMixin for event-based UI actions

## Key Features

1. **Cubit-based State Management**: Manages the state of the login form including email, password, and loading status
2. **BLoC Presentation Mixin**: Handles one-time events such as navigation and error message display without rebuilding the entire widget tree
3. **Clean Code Structure**: Well-organized folder structure following Flutter best practices
4. **Real-world Example**: Implements a complete login flow with error handling and success navigation

## Dependencies

The project uses the following key dependencies:

### flutter_bloc (^9.1.1)

A Flutter state management library that provides:
- `Cubit`: A lightweight state management solution based on streams
- `BlocProvider`: Widget for providing Cubit instances to the widget tree
- `BlocBuilder`: Widget that rebuilds when the Cubit emits new states
- `BlocListener`: Widget for reacting to state changes without rebuilding
- Reactive programming capabilities with Dart streams

**Purpose**: Core state management and reactive updates

### bloc_presentation (^1.1.2+3)

A package that extends flutter_bloc with presentation event handling:
- `BlocPresentationMixin`: Mixin for Cubit to emit one-time presentation events
- `BlocPresentationListener`: Widget to listen and handle presentation events separately from state
- Separation of concerns between state (persistent) and events (one-time)

**Purpose**: Handling UI-specific, one-time events like navigation and notifications without polluting state management

## Project Structure

```
lib/
├── main.dart                           # Application entry point
├── data/
│   └── auth_repository.dart           # Repository for authentication operations
└── presentation/
    ├── login_cubit.dart               # Cubit managing login state and events
    ├── login_page.dart                # Login screen UI
    ├── login_state.dart               # Login state definition
    ├── login_presentation_event.dart  # Presentation events (navigation, messages)
    └── home/
        └── home_page.dart             # Home screen after successful login
```

## How It Works

### State Management Flow

1. User inputs email/password → `emailChanged()` / `passwordChanged()` methods emit new state
2. Cubit emits `LoginState` update with new form values
3. `BlocBuilder` listens to state changes and rebuilds the UI accordingly

### One-Time Events Flow

1. User taps login button → `login()` method executes
2. On success: `emitPresentation(NavigateToHome())` sends one-time navigation event
3. On error: `emitPresentation(ShowErrorMessage(...))` sends one-time error event
4. `BlocPresentationListener` catches these events and executes UI actions (navigation, snackbar)
5. Events are not persisted and don't cause unnecessary rebuilds

## Learning Objectives

This project teaches you how to:

- ✅ Use Cubit for managing application state
- ✅ Integrate BLoC Presentation for handling one-time events
- ✅ Structure a Flutter app with proper separation of concerns
- ✅ Handle loading, success, and error states
- ✅ Implement navigation based on presentation events
- ✅ Use repository pattern for data access
- ✅ Build reactive UIs that respond to state changes

## Getting Started

### Prerequisites

- Flutter SDK (^3.11.5 or later)
- Dart SDK (included with Flutter)

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to launch the application

## Running the App

```bash
flutter run
```

The app will launch with a login screen. Try entering credentials to see the state management and presentation events in action.

## Key Concepts Explained

### Cubit vs. BLoC

- **Cubit**: Simpler, function-based state management (used in this project)
- **BLoC**: More complex, event-based state management with events and states

### Why BLoC Presentation?

Traditional Cubit emits both state changes and one-time events through the same stream. BLoC Presentation separates these concerns:
- **State**: Persistent, rebuilds UI every emission
- **Presentation Events**: One-time, executed but not persisted

This prevents UI logic from interfering with state management and improves code clarity.

## Resources

- [Flutter BLoC Documentation](https://bloclibrary.dev)
- [BLoC Presentation Package](https://pub.dev/packages/bloc_presentation)
- [State Management in Flutter](https://flutter.dev/docs/development/data-and-backend/state-mgmt/intro)

---

**Created to understand and master the Cubit design pattern with BLoC Presentation integration.**
