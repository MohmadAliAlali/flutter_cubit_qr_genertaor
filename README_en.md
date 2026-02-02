# Flutter Cubit QR Generator

A cross-platform Flutter application for generating QR codes, built using the Cubit state management pattern. The project demonstrates clean architecture, responsive design, and modern UI techniques.

## Features

- Generate QR codes from text or URLs.
- Download and share generated QR codes.
- Responsive design for mobile, web, and desktop.
- Glassmorphism UI components (custom glass-like buttons, boxes, and scaffolds).
- Navigation bar with Cubit state management.
- MVVM architecture for maintainable code.
- Device preview support for testing on multiple screen sizes.

## Project Structure

```
lib/
  core/
    responsive.dart         # Responsive design utilities
    widget/                 # Glassmorphism UI widgets
    route/                  # App routing
    theme/                  # Theme configuration
  features/
    home/                   # Home screen, QR generation logic
    my_work/                # Example secondary screen
    nav_bar/                # Navigation bar and Cubit logic
  main.dart                 # App entry point
assets/
  image/                    # App images
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- Dart 3.x
- Compatible IDE (VS Code, Android Studio, etc.)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/MohmadAliAlali/flutter_cubit_qr_genertaor.git
   cd flutter_cubit_qr_genertaor
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   - For mobile:
     ```bash
     flutter run
     ```
   - For web:
     ```bash
     flutter run -d chrome
     ```
   - For desktop (Windows/Linux/Mac):
     ```bash
     flutter run -d windows
     flutter run -d linux
     flutter run -d macos
     ```

## Usage

- Enter any text or URL in the input field.
- Tap "Generate QR Code" to create a QR image.
- Use "Download" to save the QR code or "Share" to send it.
- Navigate between screens using the bottom navigation bar.

## Technologies Used

- Flutter
- Cubit (flutter_bloc)
- qr_flutter (QR code generation)
- Device Preview

## Contributing

Contributions are welcome! Please fork the repository and submit a pull request.

## License

This project is licensed under the MIT License.
