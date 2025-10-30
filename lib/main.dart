import 'package:flutter/material.dart';
import 'package:hangman_game_tut/ui/colors.dart';
import 'package:hangman_game_tut/utils/game.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeApp(),
    );
  }
}

class HomeApp extends StatefulWidget {
  const HomeApp({Key? key}) : super(key: key);

  @override
  _HomeAppState createState() => _HomeAppState();
}

class _HomeAppState extends State<HomeApp> {
  //Create a list that contains the Alphabet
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
  
  @override
  void initState() {
    super.initState();
    Game.initializeGame();
  }
  
  void _restartGame() {
    setState(() {
      Game.initializeGame();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      appBar: AppBar(
        title: Text(
          "Hangman",
          style: TextStyle(
            color: AppColor.textPrimary,
            fontSize: 20,
          ),
        ),
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColor.primaryColor,
      ),
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height - kToolbarHeight,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
          // Game Status Display
          if (Game.isGameOver())
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    Game.hasWon() ? "YOU WON!" : "YOU LOST!",
                    style: TextStyle(
                      color: Game.hasWon() ? AppColor.successColor : AppColor.errorColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "The word was: ${Game.currentWord}",
                    style: TextStyle(
                      color: AppColor.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 15),
                  ElevatedButton.icon(
                    onPressed: _restartGame,
                    icon: Icon(Icons.refresh, size: 20),
                    label: Text(
                      "Play Again",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.textPrimary,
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

          // Word Display with proper letter revealing
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              Game.getDisplayWord(),
              style: TextStyle(
                color: AppColor.textPrimary,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 8,
              ),
            ),
          ),

          // Wrong Guesses Counter
          Text(
            "Wrong: ${Game.wrongTries}/6",
            style: TextStyle(
              color: AppColor.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),

          // Letters already guessed
          if (Game.selectedChar.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "Guessed: ${Game.selectedChar.join(" ")}",
                style: TextStyle(
                  color: AppColor.textSecondary,
                  fontSize: 16,
                ),
              ),
            ),

          // Game keyboard
          SizedBox(
            width: double.infinity,
            height: 250.0,
            child: GridView.count(
              crossAxisCount: 7,
              mainAxisSpacing: 8.0,
              crossAxisSpacing: 8.0,
              padding: EdgeInsets.all(8.0),
              children: alphabets.map((e) {
                bool isSelected = Game.selectedChar.contains(e);
                bool isCorrect = isSelected && Game.currentWord.contains(e);
                bool isWrong = isSelected && !Game.currentWord.contains(e);
                
                return RawMaterialButton(
                  onPressed: isSelected || Game.isGameOver()
                      ? null
                      : () {
                          setState(() {
                            Game.guessLetter(e);
                          });
                        },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  child: Text(
                    e,
                    style: TextStyle(
                      color: AppColor.textPrimary,
                      fontSize: 24.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  fillColor: isWrong 
                      ? AppColor.errorColor 
                      : isCorrect 
                          ? AppColor.successColor 
                          : isSelected 
                              ? Colors.grey[600]
                              : AppColor.accentColor,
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
