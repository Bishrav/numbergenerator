import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/widgets/buttons.dart';

class NumberGenerator extends StatefulWidget {
  const NumberGenerator({super.key});

  @override
  State<NumberGenerator> createState() => _NumberGeneratorState();
}

class _NumberGeneratorState extends State<NumberGenerator> {
  int userNumber = 0;
  int randomNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int games = 0;

  final controller = TextEditingController();
  final random = Random();

  bool gameOver = false;

  void generateNumber() {
    if (controller.text.isEmpty || gameOver) return;

    int? number = int.tryParse(controller.text);

    if (number == null || number < 1 || number > 100) return;

    setState(() {
      userNumber = number;
      randomNumber = random.nextInt(100) + 1;

      if (userNumber == randomNumber) {
        correct++;
      } else {
        incorrect++;
      }

      games++;

      if (games == 10) {
        gameOver = true;
      }

      controller.clear();
    });
  }

  void resetGame() {
    setState(() {
      userNumber = 0;
      randomNumber = 0;
      correct = 0;
      incorrect = 0;
      games = 0;
      gameOver = false;
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator'), centerTitle: true),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Games: $games / 10'),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 120,
                    width: 120,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$userNumber',
                      style: const TextStyle(fontSize: 35),
                    ),
                  ),

                  Container(
                    height: 120,
                    width: 120,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$randomNumber',
                      style: const TextStyle(fontSize: 35),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  hintText: 'Enter number from 1 to 100',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              gameButton('Generate Number', gameOver ? () {} : generateNumber),

              const SizedBox(height: 25),

              const Text(
                'Result',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              Text('Correct: $correct'),
              Text('Incorrect: $incorrect'),

              const SizedBox(height: 20),

              if (gameOver)
                Text(
                  correct > incorrect ? 'You Win!' : 'You Lose!',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              if (gameOver) gameButton('Play Again', resetGame),
            ],
          ),
        ),
      ),
    );
  }
}
