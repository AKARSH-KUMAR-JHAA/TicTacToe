import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tictactoe/toss_screen.dart';

class GameScreen extends StatefulWidget {
  final String text;
  const GameScreen({super.key,required this.text});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> board = List.filled(9, "");
 late String currentPlayer = widget.text;
  String message = "";
  int xwin=0;
  int owin=0;

  Future<void> _loadPlayer() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      currentPlayer = prefs.getString("currentPlayer") ?? widget.text;
      xwin = prefs.getInt("Xwin") ?? 0;
      owin = prefs.getInt("Owin") ?? 0;
    });
  }
  Future<void> _saveScores() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("Xwin", xwin);
    await prefs.setInt("Owin", owin);
  }


  void playMove(int index) {
    if (board[index] == "") {
      setState(() {
        board[index] = currentPlayer;
        if (checkWinner(currentPlayer)) {
          message = ("$currentPlayer Wins!");
          if(currentPlayer== "X"){
            xwin++;
          }
          else{
            owin++;
          }
        } else if (!board.contains("")) {
          message = ("It's a Draw!");
        } else {
          currentPlayer = currentPlayer == "X" ? "O" : "X";
        }
        _saveScores();
      });
    }
  }

  bool checkWinner(String player) {
    List<List<int>> winningPositions = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // cols
      [0, 4, 8], [2, 4, 6], // diagonals
    ];
    for (var pos in winningPositions) {
      if (board[pos[0]] == player &&
          board[pos[1]] == player &&
          board[pos[2]] == player) {
        return true;
      }
    }
    return false;
  }

  void showScoreboard(String message) {
      showDialog(
        context: context,

        builder:
            (_) => AlertDialog(
          title: Text("Scorecard"),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Player", style: TextStyle(fontSize: 20)),
                    Text("X", style: TextStyle(fontSize: 20)),
                    Text("O", style: TextStyle(fontSize: 20)),
                  ],
                ),
                Column(
                  children: [
                    Text("Win", style: TextStyle(fontSize: 20)),
                    Text("$xwin", style: TextStyle(fontSize: 20)),
                    Text("$owin", style: TextStyle(fontSize: 20)),
                  ],
                ),
                Column(
                  children: [
                    Text("Lose", style: TextStyle(fontSize: 20)),
                    Text("$owin", style: TextStyle(fontSize: 20)),
                    Text("$xwin", style: TextStyle(fontSize: 20)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20,),
            Center(
              child: SizedBox(
                height: 50,
                width: 150,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      xwin=0;
                      owin=0;
                      _saveScores();
                    });
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Reset",
                    style: TextStyle(fontSize: 25, color: Colors.black),
                  ),
                ),
              ),
            ),
          ],

        ),

      );
  }

  @override
  void initState() {
    super.initState();
    _loadPlayer();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // Transparent background
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black, width: 3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                " tic tac toe ".toUpperCase(),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 50,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          SizedBox(height: 50),
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                border: Border.all(color: Colors.black, width: 4),
                borderRadius: BorderRadius.circular(20), // Rounded edges
              ),
              child: GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 4,
                ),
                itemCount: 9,
                itemBuilder:
                    (context, index) => GestureDetector(
                      onTap: () => playMove(index),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            board[index],
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(message, style: TextStyle(fontSize: 40, color: Colors.white)),
          SizedBox(height: 20),
          SizedBox(
            height: 65,
            width: 350,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  board = List.filled(9, "");
                  currentPlayer = "X";
                  message = "";
                });
                Navigator.push(context, MaterialPageRoute(builder: (context) => TossScreen(),));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Play Again",
                style: TextStyle(fontSize: 35, color: Colors.black),
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 65,
            width: 350,
            child: ElevatedButton(
              onPressed: () {
                showScoreboard(message);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "ScoreBoard",
                style: TextStyle(fontSize: 35, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
