# Quick Share Feature - Flutter Assignment

This project is a Flutter implementation of the Quick Share feature UI based on the provided Figma design.

## Features Implemented
- **Main Feed**: Vertical scrolling reels-like feed using `PageView`.
- **Top Navigation Bar**: Custom app bar with tabs (Smart Post, Library, etc.).
- **Product Card Animation**: The product card fades in after 3 seconds on a new post, mimicking the design requirement.
- **Caption Editor**: Tapping "Edit Caption" opens a full-screen editor where the user can modify the caption. The "Save" button is enabled only when changes are made.
- **Loading Screen**: A simulated loading sequence showing the steps of "Building personalised Smart Posts".

## Assumptions & Decisions
- **Assets**: Since I couldn't directly export assets from the Figma file, I used high-quality placeholder images from Unsplash (for the video background and product image) and randomuser.me (for the profile picture).
- **Icons**: I utilized `font_awesome_flutter` for the social media icons and standard Material icons for others to closely match the design.
- **Architecture**: The project is structured using a simple feature-folder approach (`core` for constants/theme, `presentation` for screens and widgets). This keeps the UI code modular and easy to navigate.
- **State Management**: Given the scope of this assignment (UI only, hardcoded values), I used standard `StatefulWidget` for managing local states (like the fade-in animation and the edit caption text changes).

## How to Run

1. Make sure you have Flutter installed. If not, follow the [official guide](https://docs.flutter.dev/get-started/install).
2. Clone this repository or open the project folder.
3. Fetch dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app on an emulator or real device:
   ```bash
   flutter run
   ```

## Next Steps (If this were a real production app)
- Implement video playback using the `video_player` package instead of static images.
- Connect to a backend API to fetch real posts and user data.
- Use a state management solution (like Riverpod or BLoC) for more complex data flows.
- Implement proper routing (e.g., GoRouter).
