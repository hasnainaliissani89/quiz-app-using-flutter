import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../main_menu.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;

  const ResultScreen({super.key, required this.score, required this.total});

  static const colorizeColors = [
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.red,
  ];

  static const colorizeTextStyle = TextStyle(
    fontSize: 30.0,
    fontFamily: 'Horizon',
    fontWeight: FontWeight.bold,
  );

  static const coloList = <Color>[Colors.blue, Colors.red];

  static const List<String> images = [
    'https://game-ace.com/wp-content/uploads/2019/10/share-quizz.png',
    'https://img.freepik.com/free-vector/thank-you-your-attention-sign-illustration_23-2150318317.jpg?size=338&ext=jpg&ga=GA1.1.2082370165.1716508800&semt=ais_user',
    'https://thumbs.dreamstime.com/z/student-hand-fills-examination-quiz-paper-school-exam-test-results-wooden-school-desk-pins-calculator-vector-illustration-69815576.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdMhX7DAJb73hwwk8bdm1IiGkXuQ6NL_NxIw&s',
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => MainMenu()),
          (route) => false,
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          actions: [
            TextButton.icon(
              icon: const Icon(Icons.home, color: Colors.blue),
              label: const Text(
                'Return to Home',
                style: TextStyle(color: Colors.blue),
              ),
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => MainMenu()),
                (route) => false,
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final isWide = maxWidth >= 800;

              return SingleChildScrollView(
                child: Center(
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: isWide ? 1000 : maxWidth,
                    ),
                    child: Column(
                      children: [
                        CarouselSlider.builder(
                          itemCount: images.length,
                          options: CarouselOptions(
                            height: 160,
                            autoPlayInterval: const Duration(seconds: 2),
                            autoPlay: true,
                            aspectRatio: 2.0,
                            enlargeCenterPage: true,
                            viewportFraction: 0.6,
                          ),
                          itemBuilder: (context, index, realIdx) {
                            return Container(
                              decoration: const BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 134, 128, 128),
                                    blurRadius: 20.0,
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                child: Image.network(
                                  images[index],
                                  fit: BoxFit.cover,
                                  width: MediaQuery.of(context).size.width,
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 30),
                        Container(
                          margin: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.width * 0.10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromARGB(255, 134, 128, 128),
                                blurRadius: 20.0,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: isWide ? 40 : 20),
                                alignment: Alignment.center,
                                width: isWide ? maxWidth * 0.4 : 300.0,
                                child: DefaultTextStyle(
                                  style: TextStyle(
                                    fontSize: isWide ? 42 : 35,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  child: AnimatedTextKit(
                                    repeatForever: false,
                                    isRepeatingAnimation: true,
                                    animatedTexts: [
                                      TyperAnimatedText('Quiz Result !!!'),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: isWide ? 65 : 55),
                              PieChart(
                                dataMap: {
                                  "Your Score": score.toDouble(),
                                  "Wrong Choices": (total - score).toDouble(),
                                },
                                animationDuration: const Duration(seconds: 2),
                                chartLegendSpacing: isWide ? 48 : 32,
                                chartRadius: isWide
                                    ? maxWidth / 4
                                    : maxWidth / 2.3,
                                colorList: coloList,
                                initialAngleInDegree: 0,
                                chartType: ChartType.disc,
                                ringStrokeWidth: isWide ? 40 : 32,
                                centerText: "Result",
                                legendOptions: LegendOptions(
                                  showLegendsInRow: false,
                                  legendPosition: isWide
                                      ? LegendPosition.right
                                      : LegendPosition.bottom,
                                  showLegends: true,
                                  legendShape: BoxShape.circle,
                                  legendTextStyle: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: isWide ? 16 : 14,
                                  ),
                                ),
                                chartValuesOptions: const ChartValuesOptions(
                                  showChartValueBackground: true,
                                  showChartValues: true,
                                  showChartValuesInPercentage: false,
                                  showChartValuesOutside: false,
                                  decimalPlaces: 1,
                                ),
                              ),
                              const SizedBox(height: 55),
                              Container(
                                width: isWide ? maxWidth * 0.4 : 313.0,
                                child: TextLiquidFill(
                                  text: 'Your score is $score out of $total',
                                  waveColor: Colors.blueAccent,
                                  boxBackgroundColor: Colors.white,
                                  textStyle: TextStyle(
                                    fontSize: isWide ? 32.0 : 25.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                  boxHeight: isWide ? 45.0 : 35.0,
                                ),
                              ),
                              SizedBox(height: isWide ? 65 : 55),
                              Semantics(
                                button: true,
                                label: 'Return to Home Menu',
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                        builder: (_) => MainMenu(),
                                      ),
                                      (route) => false,
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(
                                    isWide ? 20 : 15,
                                  ),
                                  child: Container(
                                    margin: EdgeInsets.only(
                                      bottom: isWide
                                          ? 40
                                          : MediaQuery.of(context).size.height *
                                                0.02,
                                    ),
                                    height: isWide ? 60 : 50,
                                    width: isWide ? 300 : 250,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(isWide ? 20 : 15),
                                      ),
                                      gradient: const LinearGradient(
                                        colors: [Colors.orange, Colors.red],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black26,
                                          blurRadius: 5.0,
                                          offset: Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      'Return to Home',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isWide ? 20 : 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ), // end inner Column
                  ), // end Container
                ), // end Center
              ); // end SingleChildScrollView
            }, // end builder
          ), // end LayoutBuilder
        ), // end SafeArea
      ), // end Scaffold
    ); // end PopScope
  }
}
