import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:quiz_app/main_page.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;

  ResultScreen({super.key, required this.score, required this.total});

  static const colorizeColors = [
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.red,
  ];

  Color get _shading => Colors.grey.shade400;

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
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const MainPage()),
          (route) => false,
        );
        return false;
      },
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWideScreen = constraints.maxWidth > 600;

              return SingleChildScrollView(
                child: Column(
                  children: [
                    CarouselSlider.builder(
                      itemCount: images.length,
                      options: CarouselOptions(
                        height: isWideScreen ? 300 : 160,
                        autoPlayInterval: const Duration(seconds: 2),
                        autoPlay: true,
                        aspectRatio: 2.0,
                        enlargeCenterPage: true,
                        viewportFraction: isWideScreen ? 0.4 : 0.6,
                      ),
                      itemBuilder: (context, index, realIdx) {
                        return Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: _shading,
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10.0),
                            child: Image.network(
                              images[index],
                              fit: BoxFit.cover,
                              width: constraints.maxWidth,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: constraints.maxHeight * 0.05),

                    Container(
                      alignment: Alignment.center,
                      width: isWideScreen ? 500 : 300,
                      child: DefaultTextStyle(
                        style: TextStyle(
                          fontSize: isWideScreen ? 45 : 35,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                        child: AnimatedTextKit(
                          repeatForever: false,
                          isRepeatingAnimation: true,
                          animatedTexts: [TyperAnimatedText('Quiz Result !!!')],
                        ),
                      ),
                    ),
                    Container(
                      width: isWideScreen
                          ? constraints.maxWidth * 0.6
                          : constraints.maxWidth * 0.9,
                      padding: const EdgeInsets.all(20),
                      child: PieChart(
                        dataMap: {
                          "Your Score": score.toDouble(),
                          "Wrong Choices": (total - score).toDouble(),
                        },
                        animationDuration: const Duration(seconds: 2),
                        chartLegendSpacing: 32,
                        chartRadius: isWideScreen
                            ? 200
                            : MediaQuery.of(context).size.width / 2.5,
                        colorList: coloList,
                        initialAngleInDegree: 0,
                        chartType: ChartType.disc,
                        ringStrokeWidth: 32,
                        centerText: "Result",
                        legendOptions: const LegendOptions(
                          showLegendsInRow: false,
                          legendPosition: LegendPosition.right,
                          showLegends: true,
                          legendShape: BoxShape.circle,
                          legendTextStyle: TextStyle(
                            fontWeight: FontWeight.bold,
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
                    ),

                    SizedBox(height: constraints.maxHeight * 0.05),

                    SizedBox(
                      width: isWideScreen ? 450 : 313,
                      child: TextLiquidFill(
                        text: 'Your score is $score out of $total',
                        waveColor: Colors.blueAccent,
                        boxBackgroundColor: Colors.white,
                        textStyle: TextStyle(
                          fontSize: isWideScreen ? 30 : 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        boxHeight: isWideScreen ? 45 : 35,
                      ),
                    ),

                    SizedBox(height: constraints.maxHeight * 0.05),

                    InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainPage(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Container(
                        height: isWideScreen ? 60 : 50,
                        width: isWideScreen ? 300 : 250,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(15),
                          ),
                          gradient: const LinearGradient(
                            colors: [Colors.orange, Colors.red],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 5.0,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Text(
                          'Back to Home',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isWideScreen ? 22 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.05),
                  ],
                ), // end Column
              ); // end SingleChildScrollView
            }, // end builder
          ), // end LayoutBuilder
        ), // end SafeArea
      ), // end Scaffold
    ); // end PopScope
  }
}
