# Quick Share - Flutter UI Assignment

Welcome to my submission for the Flutter Developer Assignment! This project is a pixel-perfect, highly interactive Flutter implementation of the provided Figma single-page UI wireframe.

## 📱 Screenshots & Downloads

- **[Download APK](quick_share_app.apk)**

<p align="center">
  <img src="screenshots/screenshot1.png" width="200" alt="Screenshot 1"/>
  <img src="screenshots/screenshot2.png" width="200" alt="Screenshot 2"/>
  <img src="screenshots/screenshot3.png" width="200" alt="Screenshot 3"/>
  <img src="screenshots/screenshot4.png" width="200" alt="Screenshot 4"/>
  <img src="screenshots/screenshot5.png" width="200" alt="Screenshot 5"/>
  <img src="screenshots/screenshot6.png" width="200" alt="Screenshot 6"/>
</p>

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

## 🎨 Challenging Design Choices & UX Alternatives

As mentioned in the instructions (*"You can challenge design choices by motivating your alternative..."*), I took the liberty to challenge a few static elements from the Figma design that I believed could be significantly improved for a modern social media UX. Here are my alternative implementations and the motivation behind them:

1. **Challenging the Static "Assistant" Icon**
   - **Original Design:** The Figma provided a static, non-interactive "Your Assistant" logo in the top app bar. 
   - **My Alternative:** I challenged this by turning the logo into an interactive portal. Tapping the "Your Assistant" icon navigates to a fully realized **AI Assistant Chatbot Screen**. 
   - **Motivation:** A static icon for an AI assistant is a missed opportunity for user engagement. By adding an interactive chat interface (complete with typing indicators, a custom Dark Mode toggle, and simulated AI delays), it demonstrates how the feature would actually function and drastically improves the premium feel of the app.

2. **Challenging Static "Like" Buttons**
   - **Original Design:** The design assumes users will tap a small icon to interact with the feed.
   - **My Alternative:** I implemented an Instagram-style **"Double-Tap to Like" Heart Animation** directly on the main media feed.
   - **Motivation:** Modern users are conditioned by TikTok and Instagram to double-tap media to like it. By adding this familiar, satisfying micro-interaction (a massive scaling white heart), it reduces friction and increases user engagement compared to hunting for a small button.

3. **Challenging the Small Product Card**
   - **Original Design:** The Giordani Gold Lipstick product card is quite small and sits above the caption.
   - **My Alternative:** I implemented a **Hero Animation Image Viewer**. 
   - **Motivation:** Users often want to see product details clearly before buying. Tapping the small product image now fluidly detaches it from the UI and expands it into a gorgeous full-screen gallery view where they can pinch-to-zoom and pan around the high-resolution image.



4. **"Copy Caption" Snackbar Interaction**
   - **How to test:** Long-press the caption text at the bottom of the screen.
   - **Motivation:** Content creators often need to copy captions. Added a haptic vibration and customized Snackbar for immediate feedback.

5. **Fluid PageView & Splash Screen**
   - Added a beautiful Oriflame splash screen on app launch.
   - The main feed uses a vertical `PageView.builder` to simulate a real TikTok/Reels scrolling experience rather than a static single image.

## 🧠 Assumptions & Decisions

- **State Management:** Since the brief emphasized UI/UX over backend logic, I relied on Flutter's built-in `StatefulWidget` and `setState` for localized UI interactions (like the chatbot typing indicator and the double-tap heart). This avoided over-engineering the app with complex packages like BLoC or Riverpod for a simple single-page demo.
- **Assets:** The provided Figma had some rasterized images (like `.png` logos). Where possible, I swapped out blurry PNGs for scalable vector `.svg` files from the Figma export to ensure the UI looks perfectly crisp on all pixel densities.
- **Data:** All feed data, usernames, and captions are abstracted into a `constants.dart` file so the UI cleanly builds from a data model, simulating how it would work if connected to a real API.

Thank you for reviewing my submission! I look forward to discussing the architecture and UI decisions.
