import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(color: Colors.blue),
          child: const RockPaperScissors(),
        ),
      ),
    ),
  );
}

class RockPaperScissors extends StatefulWidget {
  const RockPaperScissors({super.key});

  @override
  State<RockPaperScissors> createState() {
    return _RockPaperScissorsState();
  }
}

class _RockPaperScissorsState extends State<RockPaperScissors> {
  final List<String> choices = ['Rock', 'Paper', 'Scissors'];
  String userChoice = "❓";
  String computerChoice = "❓";
  String result = '';
  var userScore = 0;
  var computerScore = 0;
  void playGame(String userSelection) {
    final random = Random();
    final compSelection = choices[random.nextInt(choices.length)];

    setState(() {
      userChoice = userSelection;
      computerChoice = compSelection;

      if (userChoice == computerChoice) {
        result = "It's a Tie 😑";
      } else if ((userChoice == 'Rock' && computerChoice == 'Scissors') ||
          (userChoice == 'Paper' && computerChoice == 'Rock') ||
          (userChoice == 'Scissors' && computerChoice == 'Paper')) {
        result = "You Win 🥳";
        userScore += 1;
      } else {
        result = "You Lose 😢";
        computerScore += 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Let's Play Rock-Paper-Scissors:"),
          const SizedBox(height: 50),
          Text(
            'You: ${userChoice == 'Rock'
                ? '✊'
                : userChoice == 'Paper'
                ? '✋'
                : userChoice == 'Scissors'
                ? '✌️'
                : '❓'}',
          ),
          Text(
            'Computer: ${computerChoice == 'Rock'
                ? '✊'
                : computerChoice == 'Paper'
                ? '✋'
                : computerChoice == 'Scissors'
                ? '✌️'
                : '❓'}',
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: choices.map((choice) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(50, 50),
                    shape: const CircleBorder(),
                  ),
                  onPressed: () => playGame(choice),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/${choice.toLowerCase()}.jpg',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          if (userChoice != "❓" && computerChoice != "❓") ...[
            Text(
              result,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('You: $userScore'),
              const SizedBox(width: 20),
              Text('Computer: $computerScore'),
            ],
          ),
          const SizedBox(height: 20),
          IconButton(
            icon: const Icon(Icons.refresh),
            iconSize: 50,
            color: Colors.white,
            onPressed: () {
              setState(() {
                userScore = 0;
                computerScore = 0;
                userChoice = "❓";
                computerChoice = "❓";
                result = '';
              });
            },
          ),
        ],
      ),
    );
  }
}
