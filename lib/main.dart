import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: Text('Dicee', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.redAccent,
          centerTitle: true,
        ),
        body: DicePage(),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;
  String fileLeftDice = '1.jpg';
  String fileRightDice = '1.jpg';
  void changeDiceFace() {
    setState(() {
      leftDiceNumber = Random().nextInt(6) + 1;
      rightDiceNumber = Random().nextInt(6) + 1;
      if (leftDiceNumber == 1) {
        fileLeftDice = '1.jpg';
      } else if (leftDiceNumber == 4) {
        fileLeftDice = '4.jpg';
      } else {
        fileLeftDice = '$leftDiceNumber.png';
      }
      if (rightDiceNumber == 1) {
        fileRightDice = '1.jpg';
      } else if (rightDiceNumber == 4) {
        fileRightDice = '4.jpg';
      } else {
        fileRightDice = '$rightDiceNumber.png';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(width: 50),
          Expanded(
            child: TextButton(
              onPressed: () {
                changeDiceFace();
              },
              child: Image.asset('assets/images/dice$fileRightDice'),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
                changeDiceFace();
              },
              child: Image.asset('assets/images/dice$fileLeftDice'),
            ),
          ),
        ],
      ),
    );
  }
}
