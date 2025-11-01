// ignore: depend_on_referenced_packages
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quiz_app/C_Sharp/quiz_screen.dart';
import 'package:quiz_app/ReactJs/quiz_screen.dart';
import 'package:quiz_app/flutter_question/quiz_screen.dart';
// ignore: depend_on_referenced_packages
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:quiz_app/python_questions/quiz_screen.dart';

class MainMenu extends StatefulWidget {
  @override
  _MainMenuState createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  final List<String> images = [
    'https://t3.ftcdn.net/jpg/03/45/97/36/360_F_345973621_sMifpCogXNoIDjmXlbLwx1QZA5ZmQVl8.jpg',
    'https://live.staticflickr.com/5225/5843577306_06fd6132f7_b.jpg',
  ];
  // CarouselController is not needed currently
  String reason = '';

  @override
  Widget build(BuildContext context) {
    void onPageChange(int index, CarouselPageChangedReason changeReason) {
      setState(() {
        reason = changeReason.toString();
      });
    }

    var shading = Colors.grey.shade400;
    // var _vertical_box =

    // Handle back button to ensure consistent behavior: return to home if possible,
    // otherwise exit the app.
    return WillPopScope(
      onWillPop: () async {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        } else {
          SystemNavigator.pop();
        }
        return false; // we've handled pop ourselves
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Home',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 12.0,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxWidth = constraints.maxWidth;
                final isWide = maxWidth >= 800;
                final cardWidth = isWide
                    ? (maxWidth - 80) / 2
                    : (maxWidth - 48) / 2;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 17.0),
                      child: CarouselSlider.builder(
                        itemCount: images.length,
                        options: CarouselOptions(
                          height: isWide ? 260 : 170,
                          autoPlayInterval: const Duration(seconds: 2),
                          autoPlay: true,
                          aspectRatio: isWide ? 16 / 6 : 2.0,
                          enlargeCenterPage: true,
                          onPageChanged: onPageChange,
                        ),
                        itemBuilder: (context, index, realIdx) {
                          return Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: shading,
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
                                width: double.infinity,
                                height: isWide ? 260 : 170,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: DefaultTextStyle(
                        style: const TextStyle(
                          fontSize: 30,
                          color: Colors.orange,
                          fontWeight: FontWeight.w900,
                        ),
                        child: AnimatedTextKit(
                          repeatForever: true,
                          animatedTexts: [
                            TypewriterAnimatedText("Let's play Quiz..."),
                            TypewriterAnimatedText("Be the first"),
                          ],
                        ),
                      ),
                    ),

                    // Responsive menu grid using Wrap
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 6.0,
                      ),
                      child: Center(
                        child: Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          alignment: WrapAlignment.center,
                          children: [
                            _MenuCard(
                              width: cardWidth,
                              height: isWide ? 180 : 150,
                              title: 'Python',
                              imageUrl:
                                  'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c3/Python-logo-notext.svg/640px-Python-logo-notext.svg.png',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => QuizScreen()),
                              ),
                            ),

                            _MenuCard(
                              width: cardWidth,
                              height: isWide ? 180 : 150,
                              title: 'Flutter',
                              imageUrl:
                                  'https://cdn-images-1.medium.com/max/1200/1*5-aoK8IBmXve5whBQM90GA.png',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => FLutterScreen(),
                                ),
                              ),
                            ),

                            _MenuCard(
                              width: cardWidth,
                              height: isWide ? 180 : 150,
                              title: 'React Js',
                              imageUrl:
                                  'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/React-icon.svg/512px-React-icon.svg.png?20220125121207',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ReactJs_screen(),
                                ),
                              ),
                            ),

                            _MenuCard(
                              width: cardWidth,
                              height: isWide ? 180 : 150,
                              title: 'C#',
                              imageUrl:
                                  'https://www.netgen.co.za/wp-content/uploads/2022/03/C-image-for-Netgen-1024x1024.png',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => CSharp()),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// Small reusable menu card for responsiveness and DRY
class _MenuCard extends StatelessWidget {
  final double width;
  final double height;
  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  const _MenuCard({
    required this.width,
    required this.height,
    required this.title,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final shading = Colors.grey.shade400;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(13)),
          boxShadow: [
            BoxShadow(
              color: shading,
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.only(top: 18, left: 8, right: 8),
        child: Column(
          children: [
            SizedBox(height: 60, width: 60, child: Image.network(imageUrl)),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
