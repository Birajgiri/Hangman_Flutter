import 'dart:math';

class Game {
  //adding the number of wrong tries (starts at 6)
  static int wrongTries = 0;
  static List<String> selectedChar = [];
  static String currentWord = "";
  
  // List of words to choose from
  static List<String> wordList = [
    "FLUTTER",
    "PROGRAMMING",
    "COMPUTER",
    "MOBILE",
    "APPLICATION",
    "SAULT",
    "TORONTO"
  ];
  
  // Initialize a new game
  static void initializeGame() {
    wrongTries = 0;
    selectedChar.clear();
    currentWord = getRandomWord();
  }
  
  // Get a random word from the list
  static String getRandomWord() {
    final random = Random();
    return wordList[random.nextInt(wordList.length)];
  }
  
  // Check if the player has won
  static bool hasWon() {
    for (String letter in currentWord.split('')) {
      if (!selectedChar.contains(letter)) {
        return false;
      }
    }
    return true;
  }
  
  // Check if the player has lost
  static bool hasLost() {
    return wrongTries >= 6;
  }
  
  // Check if the game is over
  static bool isGameOver() {
    return hasWon() || hasLost();
  }
  
  // Get the display string with revealed letters
  static String getDisplayWord() {
    String display = "";
    for (String letter in currentWord.split('')) {
      if (selectedChar.contains(letter)) {
        display += letter + " ";
      } else {
        display += "_ ";
      }
    }
    return display.trim();
  }
  
  // Process a letter guess
  static void guessLetter(String letter) {
    if (selectedChar.contains(letter) || isGameOver()) {
      return;
    }
    
    selectedChar.add(letter);
    
    // If the letter is not in the word, increment wrong tries
    if (!currentWord.contains(letter)) {
      wrongTries++;
    }
  }
}
