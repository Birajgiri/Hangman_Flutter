# Flutter Hangman Game

A modern, minimal implementation of the classic Hangman word guessing game built with Flutter for web deployment.

## 🎮 **Live Demo**
Play the game online: **https://birajgiri.github.io/Hangman_Flutter/**

## 📚 **Code Origins & Development**

### **Base Tutorial Reference:**
- **Original Tutorial:** https://youtu.be/OnOhqy799QE?si=i_iEtfgkl4R78usv
- **Base Implementation:** Basic hangman game structure with hangman figure display

### **Major Enhancements & Additions:**
- ✅ **Removed hangman figure** - Replaced with clean, minimal word-only display
- ✅ **Enhanced game logic** - Complete win/lose detection with proper game state management  
- ✅ **Expanded word library** - Added 20 programming-related words with random selection
- ✅ **Modern UI design** - Custom color scheme with deep blue theme and cyan accents
- ✅ **Improved UX** - Added guessed letters display, wrong guess counter, and restart functionality
- ✅ **Web optimization** - Built for GitHub Pages deployment with proper routing
- ✅ **Code structure** - Organized into separate utility classes with comprehensive commenting

## 🎯 **Game Features**

### **Core Gameplay:**
- **6 wrong guesses limit** - Game ends after 6 incorrect letter guesses
- **Smart letter positioning** - Correct letters appear in all matching positions
- **Win/lose detection** - Clear feedback when game completes
- **Play again functionality** - Restart with new random word

### **User Interface:**
- **Color-coded keyboard** - Green (correct), red (wrong), blue (available)
- **Progress tracking** - Display of guessed letters and wrong guess count
- **Minimal design** - Clean interface without distracting visual elements
- **Responsive layout** - Works on desktop and mobile browsers

### **Technical Features:**
- **Random word selection** - 20 programming-related terms
- **Game state management** - Proper handling of game progression
- **Web deployment** - Optimized for GitHub Pages hosting

## 🛠️ **Technology Stack**
- **Framework:** Flutter 3.35.5
- **Language:** Dart
- **Platform:** Web (Chrome, Firefox, Safari, Edge)
- **Deployment:** GitHub Pages

## 🚀 **Local Development**

### **Prerequisites:**
- Flutter SDK installed
- Chrome browser for testing

### **Run Locally:**
```bash
# Clone the repository
git clone https://github.com/Birajgiri/Hangman_Flutter.git

# Navigate to project directory
cd Hangman_Flutter

# Install dependencies
flutter pub get

# Run in Chrome
flutter run -d chrome
```

### **Build for Web:**
```bash
flutter build web --base-href "/Hangman_Flutter/"
```

## 📁 **Project Structure**
```
lib/
├── main.dart           # Main app entry point and UI components
├── utils/
│   └── game.dart       # Game logic and state management
└── ui/
    └── colors.dart     # App color scheme and theme
```

## 🎨 **Design Choices**
- **Minimal aesthetic** - Removed traditional hangman figure for cleaner look
- **Modern color palette** - Deep indigo/blue background with cyan accents
- **Typography focus** - Large, clear letters for optimal readability
- **Responsive design** - Adapts to different screen sizes

## 📝 **Attribution**
- **Base tutorial inspiration:** Flutter Hangman Tutorial by [Original Creator]
- **Enhanced and modified by:** Birajgiri
- **Additional features, design, and web deployment:** Custom implementation
