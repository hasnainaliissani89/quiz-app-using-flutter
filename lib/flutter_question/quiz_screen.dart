import 'package:flutter/material.dart';
import 'package:quiz_app/flutter_question/question_widget.dart';
import 'package:quiz_app/flutter_question/result_screen.dart';
import 'package:quiz_app/main_menu.dart';
import 'package:quiz_app/main_page.dart';

class FLutterScreen extends StatefulWidget {
  const FLutterScreen({super.key});

  @override
  _FLutterScreenState createState() => _FLutterScreenState();
}

class _FLutterScreenState extends State<FLutterScreen> {
  int currentQuestionIndex = 0;
  int score = 0;

  final List<Question_two> questions = [
    Question_two('Who developed Flutter?', [
      'Apple',
      'Google',
      'Facebook',
      'Microsoft',
    ], 'Google'),
    Question_two('What programming language is used to write Flutter apps?', [
      'Java',
      'Kotlin',
      'Swift',
      'Dart',
    ], 'Dart'),
    Question_two('What is a widget in Flutter?', [
      'A component',
      'A function',
      'A variable',
      'A class',
    ], 'A component'),
    Question_two('Which command is used to create a new Flutter project?', [
      'flutter start',
      'flutter new',
      'flutter create',
      'flutter init',
    ], 'flutter create'),
    Question_two('What method is used to create a Stateful widget?', [
      'createState',
      'build',
      'initState',
      'setState',
    ], 'createState'),
    Question_two(
      'What is the function of the build method in a StatelessWidget?',
      [
        'To initialize variables',
        'To define the UI',
        'To handle user input',
        'To manage state',
      ],
      'To define the UI',
    ),
    Question_two(
      'What is the primary function of the pubspec.yaml file?',
      [
        'Manage dependencies',
        'Store app settings',
        'Configure the build',
        'Define routes',
      ],
      'Manage dependencies',
    ),
    Question_two('Which widget is used for repeating content in Flutter?', [
      'Column',
      'Row',
      'Container',
      'ListView',
    ], 'ListView'),
    Question_two(
      'What is the use of the hot reload feature in Flutter?',
      [
        'To reload the app',
        'To reset the state',
        'To update code changes without losing state',
        'To clear the cache',
      ],
      'To update code changes without losing state',
    ),
    Question_two(
      'Which widget would you use to align content in the center of the screen?',
      ['Align', 'Center', 'Positioned', 'Stack'],
      'Center',
    ),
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
            builder: (context) =>
                ResultScreen(score: score, total: questions.length),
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
        final shouldQuit = await showDialog<bool>(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Do you want to quit?'),
              content: const Text('Progress will be lost.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('No'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Yes'),
                ),
              ],
            );
          },
        );

        if (shouldQuit == true) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const MainPage()),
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
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Exit Quiz?'),
                  content: const Text(
                    'Are you sure you want to exit? Your progress will be lost.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Stay'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Close dialog
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => MainMenu(),
                          ),
                          (route) => false,
                        );
                      },
                      child: const Text('Exit'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWideScreen = constraints.maxWidth > 600;

              return Center(
                child: SizedBox(
                  width: isWideScreen ? 800 : constraints.maxWidth,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: isWideScreen ? 40.0 : 20.0,
                        horizontal: isWideScreen ? 20.0 : 16.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Question ${currentQuestionIndex + 1}/10',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isWideScreen ? 32 : 24,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: isWideScreen ? 32 : 24),
                          Card(
                            margin: EdgeInsets.symmetric(
                              horizontal: isWideScreen ? 24.0 : 8.0,
                            ),
                            color: const Color.fromARGB(255, 88, 108, 219),
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 24.0,
                                horizontal: 16.0,
                              ),
                              child: QuestionWidget_two(
                                question: questions[currentQuestionIndex]
                                    .questionText,
                                options:
                                    questions[currentQuestionIndex].options,
                                onOptionSelected: nextQuestion,
                              ),
                            ),
                          ),
                          SizedBox(height: isWideScreen ? 32 : 24),
                        ],
                      ),
                    ),
                  ),
                ), // end Container
              ); // end Center returned from builder
            }, // end LayoutBuilder builder
          ), // end LayoutBuilder
        ), // end SafeArea
      ), // end Scaffold
    ); // end PopScope
  }
}

class Question_two {
  final String questionText;
  final List<String> options;
  final String correctOption;

  Question_two(this.questionText, this.options, this.correctOption);
}
