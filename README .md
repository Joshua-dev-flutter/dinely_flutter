# Dinely 🍔

A modern food delivery app built with Flutter that allows users to browse restaurants, view menus, and place orders.

---

## Screenshots

> To add screenshots, follow the steps below:
>
> **Step 1 — Take a screenshot**
> - Run the app on your emulator or device
> - In Android Studio, click the **camera icon** in the emulator toolbar
> - Or press `Ctrl + S` (Windows) / `Cmd + S` (Mac) inside the emulator
> - Screenshots are saved to your Desktop by default
>
> **Step 2 — Add a screenshots folder to your project**
> ```
> your_project/
> ├── screenshots/
> │   ├── home.png
> │   ├── detail.png
> │   ├── cart.png
> │   └── profile.png
> ├── lib/
> └── pubspec.yaml
> ```
>
> **Step 3 — Reference them in this README**
> Replace the placeholder table below with your actual screenshots

| Home Screen | Detail Screen | Cart | Profile |
|-------------|--------------|------|---------|
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) | ![Cart](screenshots/cart.png) | ![Profile](screenshots/profile.png) |

---

## Features

- 🍕 **Browse Restaurants** — Scroll through a list of nearby restaurants
- 🎠 **Auto-scrolling Banner** — Animated banner showcasing food deals
- 📋 **Restaurant Details** — View full menu and minimum order info
- 🛒 **Cart Screen** — View and manage your food cart
- 👤 **Profile Screen** — View and edit user profile
- 📂 **Side Drawer** — Easy navigation across the app

---

## Tech Stack

| Tool | Purpose |
|------|---------|
| Flutter | UI framework |
| Dart | Programming language |
| Provider | State management |
| Material Design Icons | Custom icons |

---

## Project Structure

```
lib/
├── main.dart                           # App entry point, Provider setup
├── models/
│   └── restaurant.dart                 # Restaurant data model
├── providers/
│   └── restaurant_provider.dart        # State management for restaurants
├── screens/
│   ├── home_screen.dart                # Main screen
│   ├── profile_screen.dart             # User profile screen
│   ├── restaurant_detail_screen.dart   # Restaurant detail screen
│   └── cart_screen.dart                # Cart screen
├── widgets/
│   ├── banner_widget.dart              # Auto-scrolling banner
│   └── restaurant_card.dart            # Restaurant list card
assets/
└── data.json                           # Local restaurant data
screenshots/
├── home.png                            # Add your screenshots here
├── detail.png
├── cart.png
└── profile.png
```

---

## Getting Started

### Prerequisites
- Flutter SDK installed — [Install Flutter](https://docs.flutter.dev/get-started/install)
- Android Studio or VS Code
- An Android/iOS emulator or physical device

### Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/dinely.git
```

2. Navigate to the project folder
```bash
cd dinely
```

3. Install dependencies
```bash
flutter pub get
```

4. Run the app
```bash
flutter run
```

---

## Dependencies

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.2
  material_design_icons_flutter: ^7.0.7296
```

---

## Data Format

The app reads from `assets/data.json`. Each restaurant entry follows this format:

```json
[
  {
    "placeName": "Burger Palace",
    "placeImage": "images/burger.jpg",
    "placeItems": ["Beef Burger", "Chicken Burger", "Fries"],
    "minOrder": 1500
  }
]
```

---

## Roadmap

- [ ] Search and filter restaurants
- [ ] Add to cart functionality
- [ ] User authentication
- [ ] Real backend integration
- [ ] Order tracking
- [ ] Push notifications
- [ ] Dark mode

---

## Known Issues

- Cart screen is currently a placeholder
- Profile screen uses hardcoded data
- No real authentication yet

---

## Author

**Olowookere**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your Name](https://linkedin.com/in/yourname)

---

## License

This project is licensed under the MIT License.

---

> Built as a portfolio project to demonstrate Flutter development skills including state management with Provider, clean architecture, and JSON data handling.
