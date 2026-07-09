# Quick Share - Flutter UI Assignment

Welcome to my submission for the Flutter Developer Assignment! This project is a pixel-perfect, highly interactive Flutter implementation of the provided Figma single-page UI wireframe.

## 🚀 How to Run the Project

This project relies on standard Flutter dependencies.

1. Clone the repository
2. Ensure you are on the stable channel of Flutter (`flutter channel stable` & `flutter upgrade`)
3. Install dependencies:
```bash
flutter pub get
```
4. Run the application:
```bash
flutter run
```
*(Recommended: Run on an iOS Simulator or Android Emulator for the best UI/UX experience)*

## 🏗️ Folder Structure & Architecture

I have architected the project with a clean, modular structure, keeping **separation of concerns** in mind so it's ready to scale.

```
lib/
├── core/                   # Core configurations
│   ├── constants.dart      # Hardcoded dummy data 
│   └── theme.dart          # Global theming (colors, fonts, etc.)
├── presentation/           # UI Layer
│   ├── screens/            # Full-page screen layouts (Splash, Feed, Chatbot, etc.)
│   └── widgets/            # Reusable UI components (TopNav, ProductCard, FeedItem, etc.)
└── main.dart               # App entry point
```

## ✨ Bonus Features & UX Improvements

The assignment brief encouraged adding "extra touches that improve UX or demonstrate creativity." I went above and beyond to make the application feel like a premium, production-ready app:

1. **Instagram "Double-Tap to Like" Heart Animation**
   - **How to test:** Double-tap anywhere on the main background image/video.
   - **What happens:** A massive white heart smoothly scales up, fades in, and fades out, replicating a familiar and satisfying micro-interaction.

2. **Hero Animation Image Viewer**
   - **How to test:** Tap the small Giordani Gold Lipstick product card sitting above the caption.
   - **What happens:** The image fluidly detaches from the UI and expands into a gorgeous full-screen gallery view using Flutter's `Hero` widget. In full-screen, you can pinch-to-zoom and pan.

3. **"Your Assistant" AI Chatbot Screen**
   - **How to test:** Tap the "Your Assistant" logo in the top-left navigation bar.
   - **What happens:** Smoothly navigates to a fully realized mockup of an AI Assistant Chatbot, complete with simulated typing delays, chat bubbles, and a dedicated **Dark Mode Toggle** just for the chat experience!

4. **"Copy Caption" Snackbar Interaction**
   - **How to test:** Long-press the caption text at the bottom of the screen.
   - **What happens:** A lightweight haptic vibration triggers, the text is copied to the clipboard, and a slick, customized Snackbar drops in to notify the user.

5. **Fluid PageView & Splash Screen**
   - Added a beautiful Oriflame splash screen on app launch.
   - The main feed uses a vertical `PageView.builder` to simulate a real TikTok/Reels scrolling experience (just swipe up/down to seamlessly transition between dummy feed items).

## 🧠 Assumptions & Decisions

- **State Management:** Since the brief emphasized UI/UX over backend logic, I relied on Flutter's built-in `StatefulWidget` and `setState` for localized UI interactions (like the chatbot typing indicator and the double-tap heart). This avoided over-engineering the app with complex packages like BLoC or Riverpod for a simple single-page demo.
- **Assets:** The provided Figma had some rasterized images (like `.png` logos). Where possible, I swapped out blurry PNGs for scalable vector `.svg` files from the Figma export to ensure the UI looks perfectly crisp on all pixel densities.
- **Data:** All feed data, usernames, and captions are abstracted into a `constants.dart` file so the UI cleanly builds from a data model, simulating how it would work if connected to a real API.

Thank you for reviewing my submission! I look forward to discussing the architecture and UI decisions.
