# VoltGrid Pro

Professional electrical calculations desktop application for Windows.

## Architecture

This project follows **Clean Architecture** with **MVVM** pattern:

- **Domain Layer**: Business logic, entities, use cases
- **Data Layer**: Data models, repositories, data sources
- **Presentation Layer**: ViewModels, Views, Widgets

## Project Structure

```
lib/
├── core/                    # Core utilities and base classes
├── features/
│   └── electrical_calculations/
│       ├── domain/         # Business logic
│       ├── data/           # Data handling
│       └── presentation/   # UI (MVVM)
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Windows 10 or higher

### Installation

1. Install Flutter: https://docs.flutter.dev/get-started/install/windows
2. Clone this repository
3. Run `flutter pub get`
4. Run `flutter run -d windows`

### Build for Windows

```bash
flutter build windows --release
```

## Features

- ✅ Support data input form
- ✅ Electrical calculations
- ✅ Data table with voltage levels (MT-34.5 kV, MT-13.2 kV, BT)
- ✅ Project management
- ✅ Dark mode support

## License

Proprietary - All rights reserved
