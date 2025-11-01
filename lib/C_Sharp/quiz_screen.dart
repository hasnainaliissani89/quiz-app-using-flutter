import 'package:flutter/material.dart';
import 'package:quiz_app/C_Sharp/question_widget.dart';
import 'package:quiz_app/C_Sharp/result_screen.dart' as result_screen;
import '../main_menu.dart';

class CSharp extends StatefulWidget {
  @override
  _CSharpState createState() => _CSharpState();
}

class _CSharpState extends State<CSharp> {
  int currentQuestionIndex = 0;
  int score = 0;

  final List<Question> questions = [
    Question('Who developed the C# language?', [
      'Microsoft',
      'Apple',
      'Google',
      'IBM',
    ], 'Microsoft'),
    Question('What is the file extension for C# files?', [
      '.cs',
      '.csharp',
      '.c',
      '.cpp',
    ], '.cs'),
    Question('Which keyword is used to define a class in C#?', [
      'class',
      'Class',
      'define',
      'object',
    ], 'class'),
    Question('Which method is the entry point of a C# program?', [
      'Main',
      'main',
      'Start',
      'Entry',
    ], 'Main'),
    Question('Which of the following is a value type in C#?', [
      'Array',
      'Class',
      'Enum',
      'String',
    ], 'Enum'),
    Question('What is used to handle exceptions in C#?', [
      'try-catch',
      'error handling',
      'throw-catch',
      'try-except',
    ], 'try-catch'),
    Question('Which keyword is used to inherit a class in C#?', [
      'inherits',
      'base',
      'extends',
      'inherits',
    ], 'inherits'),
    Question(
      'What is the purpose of the using statement in C#?',
      [
        'To include namespaces',
        'To handle exceptions',
        'To create a class',
        'To define a method',
      ],
      'To include namespaces',
    ),
    Question('What is the default access modifier for a class in C#?', [
      'public',
      'private',
      'protected',
      'internal',
    ], 'internal'),
    Question('Which collection is used to store key-value pairs in C#?', [
      'ArrayList',
      'List',
      'Dictionary',
      'Queue',
    ], 'Dictionary'),
  ];

  void nextQuestion(String selectedOption) {
    if (questions[currentQuestionIndex].correctOption == selectedOption) {
      score++;
    }

    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => result_screen.ResultScreen(
              score: score,
              total: questions.length,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        final nav = Navigator.of(context);
        final exit = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exit Quiz?'),
            content: const Text(
              'Are you sure you want to exit? Your progress will be lost.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Stay'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Exit'),
              ),
            ],
          ),
        );

        if (exit == true) {
          nav.pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => MainMenu()),
            (route) => false,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.blue.shade900,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () async {
              final nav = Navigator.of(context);
              final exit = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Exit Quiz?'),
                  content: const Text(
                    'Are you sure you want to exit? Your progress will be lost.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Stay'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Exit'),
                    ),
                  ],
                ),
              );

              if (exit == true) {
                nav.pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => MainMenu()),
                  (route) => false,
                );
              }
            },
          ),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth;
            final isWide = maxWidth >= 800;

            return Center(
              child: SizedBox(
                width: isWide ? 1000 : maxWidth,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: isWide ? 40.0 : 20.0,
                      horizontal: isWide ? 24.0 : 12.0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Question ${currentQuestionIndex + 1}/10',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isWide ? 28 : 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: isWide ? 32 : 20),
                        Card(
                          margin: EdgeInsets.symmetric(
                            horizontal: isWide ? 24.0 : 8.0,
                          ),
                          color: const Color.fromARGB(255, 88, 108, 219),
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              isWide ? 30 : 20,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(isWide ? 30.0 : 20.0),
                            child: QuestionWidget(
                              question:
                                  questions[currentQuestionIndex].questionText,
                              options: questions[currentQuestionIndex].options,
                              onOptionSelected: nextQuestion,
                            ),
                          ),
                        ),
                        SizedBox(height: isWide ? 32 : 20),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Question {
  final String questionText;
  final List<String> options;
  final String correctOption;

  Question(this.questionText, this.options, this.correctOption);
}
