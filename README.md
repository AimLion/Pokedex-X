# Pokedex X - Flutter Mobile Application

## Overview
Pokedex X is a comprehensive Pokemon information browser developed using Flutter. This application serves as a modern, interactive Pokedex that allows users to explore Pokemon across different regions, create custom teams, and access detailed information about each Pokemon.

## Features
- **Authentication System**: Secure login system using Pokemon credentials
- **Regional Pokedex**: Browse Pokemon organized by their native regions
- **Search Functionality**: Quick search feature to find specific Pokemon
- **Team Builder**: Create and manage custom Pokemon teams
- **Detailed Information**: Access comprehensive data about each Pokemon including:
  - Type information
  - Evolution chains
  - Base stats
  - Move sets
  - Regional variants

## Technical Implementation
- Built with Flutter for cross-platform compatibility (iOS & Android)
- RESTful API integration with [PokeAPI](https://pokeapi.co/)
- Local data persistence using SQLite database
- State management using Flutter's built-in setState
- Shared preferences for user session management
- Custom UI components for consistent design

## Project Structure
```
lib/
├── auth/ # Authentication related views
├── components/ # Reusable UI components
├── database/ # Local database implementation
├── network/ # API services and network calls
├── views/ # Main application views
│ └── teams/ # Team management features
├── global_resources.dart # Global variables and utilities
└── main.dart # Application entry point
```

## Dependencies
- `http`: API calls to PokeAPI
- `sqflite`: Local database management
- `shared_preferences`: User session management
- `flutter_expandable_fab`: Enhanced UI components

## Learning Outcomes
- Implementation of REST API integration
- Local data persistence with SQLite
- State management in Flutter
- Clean architecture principles
- User interface design
- Cross-platform development

## Future Enhancements
- Offline mode functionality
- Advanced search filters
- Social features for sharing teams
- Battle simulation system
- Integration with Pokemon HOME

## Installation
1. Clone the repository
2. Ensure Flutter is installed and setup
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the application

## Developer
This project was developed as part of my academic portfolio, demonstrating proficiency in mobile application development using Flutter and understanding of software architecture principles.
