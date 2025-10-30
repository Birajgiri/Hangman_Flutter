import 'package:flutter/material.dart';
import 'package:hangman_game_tut/ui/colors.dart';
import 'package:hangman_game_tut/utils/game.dart';

/// Main application entry point
void main() {
  runApp(const MyApp());
}

/// Root application widget - Sets up MaterialApp with custom theme
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hangman Game',
      home: HomeApp(),
      debugShowCheckedModeBanner: false, // Hide debug banner for cleaner look
    );
  }
}

/// Main game screen widget - Handles the hangman game interface
class HomeApp extends StatefulWidget {
  const HomeApp({Key? key}) : super(key: key);

  @override
  _HomeAppState createState() => _HomeAppState();
}

/// Game state management and UI rendering
class _HomeAppState extends State<HomeApp> {
  /// Complete alphabet for the virtual keyboard
  /// Used to generate clickable letter buttons
  List<String> alphabets = [
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
    "O",
    "P",
    "Q",
    "R",
    "S",
    "T",
    "U",
    "V",
    "W",
    "X",
    "Y",
    "Z"
  ];
  
  /// Initialize the game when the widget is first created
  /// Sets up the first random word and resets all game state
  @override
  void initState() {
    super.initState();
    Game.initializeGame(); // Initialize new game with random word
  }
  
  /// Restart the game with a new random word
  /// Called when user clicks "Play Again" button
  /// ENHANCEMENT: Added restart functionality not in original tutorial
  void _restartGame() {
    setState(() {
      Game.initializeGame(); // Reset game state and select new word
    });
  }
  /// Build the main game interface
  /// MAJOR ENHANCEMENT: Complete UI redesign from tutorial
  /// Added responsive layout, game state management, and modern styling
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ENHANCEMENT: Custom color scheme instead of default Material colors
      backgroundColor: AppColor.primaryColor,
      
      // Simple app bar with minimal design approach
      // CHANGE: Removed shadow and used consistent color theming
      appBar: AppBar(
        title: Text(
          "Hangman",
          style: TextStyle(
            color: AppColor.textPrimary,
            fontSize: 20,
          ),
        ),
        elevation: 0,              // Flat design - no shadow
        centerTitle: true,         // Center the title
        backgroundColor: AppColor.primaryColor, // Match body background
      ),
      // ENHANCEMENT: Scrollable layout with proper constraints for all screen sizes
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height - kToolbarHeight,
          ),
          // ENHANCEMENT: Structured layout with proper spacing and alignment
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
          
          /// MAJOR ENHANCEMENT: Game over state display with win/lose feedback
          /// Original tutorial lacked proper game ending and replay functionality
          if (Game.isGameOver())
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // Dynamic win/lose message with color coding
                  Text(
                    Game.hasWon() ? "YOU WON!" : "YOU LOST!",
                    style: TextStyle(
                      // Color changes based on game outcome for clear feedback
                      color: Game.hasWon() ? AppColor.successColor : AppColor.errorColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  // ENHANCEMENT: Show the correct word after game ends
                  Text(
                    "The word was: ${Game.currentWord}",
                    style: TextStyle(
                      color: AppColor.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 15),
                  // MAJOR ENHANCEMENT: Play Again button with modern styling
                  // Original tutorial lacked replay functionality
                  ElevatedButton.icon(
                    onPressed: _restartGame, // Calls our custom restart method
                    icon: Icon(Icons.refresh, size: 20),
                    label: Text(
                      "Play Again",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.textPrimary,
                      // Button color changes based on win/lose state
                      foregroundColor: Game.hasWon() ? AppColor.successColor : AppColor.errorColor,
                      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          /// ENHANCEMENT: Main word display with dynamic letter revealing
          /// Shows guessed letters and underscores for remaining letters
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              Game.getDisplayWord(), // Uses our enhanced display method
              style: TextStyle(
                color: AppColor.textPrimary,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 8, // Wide spacing for better readability
              ),
            ),
          ),

          /// ENHANCEMENT: Wrong guess counter with clear progress indication
          /// Shows player how close they are to losing (6 wrong guesses = loss)
          Text(
            "Wrong: ${Game.wrongTries}/6",
            style: TextStyle(
              color: AppColor.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),

          /// ENHANCEMENT: Display previously guessed letters for reference
          /// Helps players avoid duplicate guesses and track progress
          if (Game.selectedChar.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "Guessed: ${Game.selectedChar.join(" ")}",
                style: TextStyle(
                  color: AppColor.textSecondary, // Subtle color for secondary info
                  fontSize: 16,
                ),
              ),
            ),

          /// MAJOR ENHANCEMENT: Interactive alphabet keyboard grid
          /// Original tutorial likely had simple letter selection
          /// Now features color-coded feedback and proper state management
          SizedBox(
            width: double.infinity,
            height: 250.0,
            child: GridView.count(
              crossAxisCount: 7,     // 7 letters per row for optimal mobile layout
              mainAxisSpacing: 8.0,  // Vertical spacing between buttons
              crossAxisSpacing: 8.0, // Horizontal spacing between buttons
              padding: EdgeInsets.all(8.0),
              children: alphabets.map((e) {
                // ENHANCEMENT: Smart button state detection
                bool isSelected = Game.selectedChar.contains(e);
                bool isCorrect = isSelected && Game.currentWord.contains(e);
                bool isWrong = isSelected && !Game.currentWord.contains(e);
                
                return RawMaterialButton(
                  // ENHANCEMENT: Disable button after selection or game end
                  onPressed: isSelected || Game.isGameOver()
                      ? null  // Disabled state
                      : () {
                          setState(() {
                            Game.guessLetter(e); // Process the guess
                          });
                        },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  child: Text(
                    e, // Display the letter
                    style: TextStyle(
                      color: AppColor.textPrimary,
                      fontSize: 24.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  // MAJOR ENHANCEMENT: Color-coded visual feedback system
                  // Red = wrong guess, Green = correct guess, Grey = disabled, Blue = available
                  fillColor: isWrong 
                      ? AppColor.errorColor    // Wrong guess - red
                      : isCorrect 
                          ? AppColor.successColor // Correct guess - green
                          : isSelected 
                              ? Colors.grey[600]  // Already guessed - grey
                              : AppColor.accentColor, // Available - blue
                );
              }).toList(),
            ),
          )
            ],
          ),
        ),
      ),
    );
  }
}
