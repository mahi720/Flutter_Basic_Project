import 'dart:math';

import 'package:flutter/material.dart';

class Dice extends StatefulWidget {
  const Dice({super.key});

  @override
  State<Dice> createState() => _DiceState();
}

class _DiceState extends State<Dice>
with SingleTickerProviderStateMixin
{


  int leftDice = 1;
  int rightDice = 1;

  int winCount = 0;
  bool isWinner = false;

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState(){
    super.initState();
    _controller = AnimationController(vsync: this,
    duration: const Duration(milliseconds: 400),);

    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.2)
        .animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));
  }


  void rollDice(){
    setState(() {
      leftDice = Random().nextInt(6) + 1;
      rightDice = Random().nextInt(6) + 1;

      if (leftDice == rightDice) {
        winCount++;
        isWinner = true;
        _controller.forward(from: 0);
      } else {
        isWinner = false;
      }
    });
  }

  void resetGame() {
    setState(() {
      winCount = 0;
      isWinner = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: isWinner
              ? const Text(
            "🎉 WINNER 🎉",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          )
              : const SizedBox(),
        ),
        const SizedBox(height: 10),

        Text(
          "Total Win Count: $winCount",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          'Roll The Dice',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 30),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(4, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset('assets/dice-$leftDice.png', height: 100, width: 100),
              Image.asset('assets/dice-$rightDice.png', height: 100, width: 100),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ElevatedButton(
          onPressed: rollDice,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 40,
              vertical: 20,
            ),
            backgroundColor: Colors.orangeAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            shadowColor: Colors.black38,
            elevation: 10,
          ),
          child: const Text('Roll Dice', style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87
          ),),
        ),
        const SizedBox(height: 20),

        OutlinedButton(
          onPressed: resetGame,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Colors.black),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: const Text(
            "Reset Count",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
        ),
      ],
    );
  }
}
