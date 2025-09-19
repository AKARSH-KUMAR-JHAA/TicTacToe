import 'package:flutter/material.dart';
import 'package:tictactoe/toss_screen.dart';

import 'game_screen.dart';

void main(){
  runApp(Tictactoe());
}
class Tictactoe extends StatelessWidget {
  const Tictactoe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TossScreen(),
    );
  }
}

