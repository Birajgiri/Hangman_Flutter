/*
 * Game Logic and State Management for Flutter Hangman
 * 
 * MAJOR ENHANCEMENTS from original tutorial:
 * - Expanded word list from single word to 20+ programming terms
 * - Added comprehensive win/lose detection methods
 * - Implemented proper game state management
 * - Added random word selection functionality
 * - Enhanced letter processing with complete game flow
 */

import 'dart:math';

/// Static class to manage all hangman game logic and state
/// Uses static members to maintain game state across widget rebuilds
class Game {
  /// Counter for wrong letter guesses (0-6, game ends at 6)
  /// MODIFIED: Changed from 'tries' to 'wrongTries' for clarity
  static int wrongTries = 0;
  
  /// List of all letters that have been guessed by the player
  /// Used to disable buttons and track game progress
  static List<String> selectedChar = [];
  
  /// The current word being guessed
  /// ENHANCEMENT: Now dynamically selected from wordList instead of hardcoded
  static String currentWord = "";
  
  /// Expanded collection of programming-related words for the game
  /// MAJOR ENHANCEMENT: Original tutorial used single hardcoded word
  /// Now includes 20+ terms for varied gameplay experience
  static List<String> wordList = [
    "FLUTTER",      // Mobile app framework
    "PROGRAMMING",  // Software development
    "COMPUTER",     // Hardware/technology
    "MOBILE",       // Platform type
    "APPLICATION",  // Software type
    "DEVELOPER",    // Job role
    "CODING",       // Activity
    "SOFTWARE",     // Digital product
    "DESIGN",       // Creative process
    "TECHNOLOGY",   // Field/industry
    "ALGORITHM",    // Problem-solving method
    "DATABASE",     // Data storage
    "NETWORK",      // Connectivity
    "SECURITY",     // Protection
    "INTERFACE",    // User interaction
    "FRAMEWORK",    // Development structure
    "LIBRARY",      // Code collection
    "FUNCTION",     // Code block
    "VARIABLE",     // Data container
    "DEBUGGING"     // Error fixing
  ];
  
  /// Initialize a new game with a randomly selected word
  /// MAJOR ENHANCEMENT: Original tutorial used fixed word
  /// Now provides dynamic word selection for replay value
  static void initializeGame() {
    wrongTries = 0;         // Reset wrong guess counter
    selectedChar.clear();   // Clear all previous guesses
    currentWord = getRandomWord(); // Select new random word
  }
  
  /// Select a random word from the expanded word list
  /// ENHANCEMENT: Separated random selection logic for better code organization
  /// @return String randomly selected word from wordList
  static String getRandomWord() {
    final random = Random();
    return wordList[random.nextInt(wordList.length)];
  }
  
  /// Check if the player has successfully guessed the entire word
  /// MAJOR ENHANCEMENT: Complete win detection logic added
  /// Original tutorial lacked proper win condition checking
  /// @return bool true if all letters have been guessed
  static bool hasWon() {
    for (String letter in currentWord.split('')) {
      if (!selectedChar.contains(letter)) {
        return false; // Found an unguessed letter
      }
    }
    return true; // All letters have been guessed
  }
  
  /// Check if the player has lost the game
  /// MAJOR ENHANCEMENT: Proper lose condition based on wrong guess limit
  /// Original tutorial lacked game-ending logic
  /// @return bool true if player has made 6 or more wrong guesses
  static bool hasLost() {
    return wrongTries >= 6; // Standard hangman rule: 6 wrong guesses = loss
  }
  
  /// Check if the current game has ended (either won or lost)
  /// ENHANCEMENT: Added game state helper method for UI logic
  /// @return bool true if game is finished, false if still in progress
  static bool isGameOver() {
    return hasWon() || hasLost(); // Game ends on win or loss
  }
  
  /// Generate the display version of the current word
  /// Shows guessed letters and underscores for unguessed letters
  /// ENHANCEMENT: Added proper spacing between characters for better UI
  /// @return String formatted like "F L U _ _ E R" for partially guessed word
  static String getDisplayWord() {
    String display = "";
    for (String letter in currentWord.split('')) {
      if (selectedChar.contains(letter)) {
        display += letter + " "; // Show correctly guessed letter
      } else {
        display += "_ ";         // Show blank for unguessed letter
      }
    }
    return display.trim(); // Remove trailing space
  }
  
  /// Process a player's letter guess and update game state
  /// ENHANCEMENT: Added game-over check to prevent invalid moves
  /// Properly tracks wrong guesses for game-ending logic
  /// @param letter The uppercase letter being guessed
  static void guessLetter(String letter) {
    // Prevent duplicate guesses and moves after game ends
    if (selectedChar.contains(letter) || isGameOver()) {
      return;
    }
    
    selectedChar.add(letter); // Add to guessed letters list
    
    // If the letter is not in the word, increment wrong tries
    if (!currentWord.contains(letter)) {
      wrongTries++; // Track incorrect guesses for loss condition
    }
  }
}
