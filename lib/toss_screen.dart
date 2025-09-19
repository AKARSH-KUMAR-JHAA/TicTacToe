import 'dart:math';

import 'package:flutter/material.dart';
import 'package:tictactoe/game_screen.dart';

class TossScreen extends StatefulWidget {
  const TossScreen({super.key});

  @override
  State<TossScreen> createState() => _TossScreenState();
}

class _TossScreenState extends State<TossScreen> {
  var random = Random();
  String choose = "";
  String winner = "";
  bool tossdone = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(color: Colors.blue,
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(choose,style: TextStyle(fontSize: 50,color: Colors.white),),
            SizedBox(height: 50,),
            Center(
              child: Container(
                height: 50,
                width: 150,
                child: ElevatedButton(
                  onPressed: () {
                    if(tossdone == false){
                      int toss = random.nextInt(2);
                      setState(() {

                        if(toss==1){
                          choose = "X Wins!!";
                          winner = "X";
                        }
                        else{
                          choose = "O Wins!!";
                          winner = "O";
                        }

                      });
                      tossdone = true;
                    }

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Roll",
                    style: TextStyle(fontSize: 25, color: Colors.black),
                  ),
                ),
              ),
            ),
            SizedBox(height: 50,),
            Center(
              child: Container(
                height: 65,
                width: 300,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen(text: winner,),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Play Game",
                    style: TextStyle(fontSize: 25, color: Colors.black),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
