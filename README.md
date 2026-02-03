# Presented on Tue 3rd Feb 2026
# Flutter Tab Bar Application

A modern Flutter application demonstrating a custom animated tab bar implementation with smooth transitions and elegant UI design.

## 📱 Project Overview

This Flutter application showcases a creative and animated bottom navigation tab bar that provides an enhanced user experience with smooth transitions between different screens.

## 🎯 Features

- **Custom Animated Tab Bar**: A beautifully designed bottom navigation with animated transitions
- **Smooth Screen Transitions**: Fade animations when switching between tabs
- **Three Main Screens**: Home, Explore, and Profile
- **Modern UI Design**: Material Design 3 with custom color scheme
- **Responsive Layout**: Adapts to different screen sizes

## 🏗️ Project Structure

```
lib/
├── main.dart                      # App entry point
├── screens/
│   ├── main_tab_screen.dart      # Main screen with tab navigation logic
│   ├── home_screen.dart          # Home tab content
│   ├── explore_screen.dart       # Explore tab content
│   └── profile_screen.dart       # Profile tab content
└── widgets/
    ├── custom_tab_bar.dart       # Custom animated tab bar widget
    ├── explore_card.dart         # Card widget for explore screen
    ├── feature_card.dart         # Feature card widget
    └── profile_option.dart       # Profile option widget
```

## 🎨 Understanding the Tab Bar Widget

### CustomTabBar Widget (`widgets/custom_tab_bar.dart`)

The `CustomTabBar` is a custom-built bottom navigation widget that provides animated tab switching with the following characteristics:

#### Key Features:
1. **Animated Selection State**: Selected tabs expand to show label text
2. **Color-Coded Tabs**: Each tab has a unique theme color
3. **Smooth Transitions**: 300ms animation duration with easeInOut curve
4. **Visual Feedback**: Selected tabs have a colored background with opacity

#### Widget Properties:

```dart
class CustomTabBar extends StatelessWidget {
  final int currentIndex;        // Currently selected tab index (0-2)
  final Function(int) onTabTapped; // Callback function when tab is tapped
}
```

#### Tab Configuration:

| Tab Index | Icon | Label | Color |
|-----------|------|-------|-------|
| 0 | home_rounded | Home | Purple (#6C63FF) |
| 1 | explore_rounded | Explore | Pink (#FF6B9D) |
| 2 | person_rounded | Profile | Teal (#00D4AA) |

#### How It Works:

1. **Container Setup**: 
   - White background with shadow for depth
   - SafeArea ensures content doesn't overlap with system UI
   - Symmetric padding for spacing

2. **Tab Items**:
   - Built using `_buildTabItem()` method
   - Uses `GestureDetector` for tap handling
   - `AnimatedContainer` for smooth size transitions

3. **Selection Animation**:
   - **Unselected**: Shows only icon in gray color with minimal padding
   - **Selected**: Shows icon + label with theme color and expanded background

4. **Visual States**:
   ```dart
   // Unselected State
   - Icon: Gray (Colors.grey.shade400)
   - Background: Transparent
   - Padding: 12px horizontal
   
   // Selected State
   - Icon: Theme color
   - Background: Theme color with 15% opacity
   - Padding: 20px horizontal
   - Label: Visible with bold font
   ```

### MainTabScreen (`screens/main_tab_screen.dart`)

This screen manages the tab navigation logic and screen transitions.

#### Key Components:

1. **State Management**:
   ```dart
   int _currentIndex = 0;  // Tracks active tab
   ```

2. **Animation Controller**:
   - Uses `TickerProviderStateMixin` for animation synchronization
   - 300ms duration for smooth transitions
   - `Curves.easeInOut` for natural animation feel

3. **Screen List**:
   ```dart
   final List<Widget> _screens = [
     const HomeScreen(),
     const ExploreScreen(),
     const ProfileScreen(),
   ];
   ```

4. **Tab Switch Logic**:
   ```dart
   void _onTabTapped(int index) {
     if (_currentIndex != index) {
       _animationController.reset();    // Reset animation
       setState(() {
         _currentIndex = index;         // Update current tab
       });
       _animationController.forward();  // Play animation
     }
   }
   ```

5. **Fade Transition**:
   - Wraps screen content with `FadeTransition`
   - Provides smooth fade-in effect when switching tabs

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. **Clone the repository**:
   ```bash
   git clone <your-repo-url>
   cd flutter_application_1
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the application**:
   ```bash
   flutter run
   ```

### Images of the outcome 
<img width="1206" height="2622" alt="Simulator Screenshot - fultter project 1 - 2026-02-03 at 11 49 55" src="https://github.com/user-attachments/assets/f37c62ae-7383-4c01-80bf-91948afd53c1" />
<img width="1206" height="2622" alt="Simulator Screenshot - fultter project 1 - 2026-02-03 at 11 50 01" src="https://github.com/user-attachments/assets/4bf84fc0-fe5f-40ee-b315-1e1c41996733" />
<img width="1206" height="2622" alt="Simulator Screenshot - fultter project 1 - 2026-02-03 at 11 50 06" src="https://github.com/user-attachments/assets/ca778901-0a83-4753-a24f-b3c96b76c00a" />



