import 'package:flutter/material.dart';
import 'package:quiz_app/main_menu.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // Tap animation state removed: button uses simple navigation and consistent sizing

  double adaptive(double value, double min, double max) {
    // Clamps a proportional value within a safe range
    return value.clamp(min, max);
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenHeight = mq.size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          final isWide = maxWidth >= 800;

          // Constrain overall content width on very wide screens
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isWide ? 1000 : maxWidth),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left: Image (takes ~50%)
                          Expanded(
                            flex: 6,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(20),
                                topLeft: Radius.circular(20),
                              ),
                              child: Image.network(
                                'https://t4.ftcdn.net/jpg/03/32/68/71/360_F_332687153_gmsohq86koOEWFYlYSI3N6xzb1zIcG88.jpg',
                                height: 520,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Right: Content
                          Expanded(
                            flex: 5,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 36,
                              ),
                              color: Colors.white,
                              child: _buildContent(
                                context,
                                maxWidth,
                                screenHeight,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          // Top image for narrow screens
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                            ),
                            child: Image.network(
                              'https://t4.ftcdn.net/jpg/03/32/68/71/360_F_332687153_gmsohq86koOEWFYlYSI3N6xzb1zIcG88.jpg',
                              height: adaptive(screenHeight * 0.45, 220, 420),
                              width: maxWidth,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Container(
                            width: maxWidth,
                            padding: EdgeInsets.symmetric(
                              horizontal: maxWidth * 0.08,
                              vertical: adaptive(screenHeight * 0.04, 20, 50),
                            ),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(25),
                                topRight: Radius.circular(25),
                              ),
                            ),
                            child: _buildContent(
                              context,
                              maxWidth,
                              screenHeight,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Extracted builder for the right-side / bottom content so both layouts share the same UI
Widget _buildContent(BuildContext context, double width, double height) {
  final isWide = width >= 800;
  double adaptiveLocal(double value, double min, double max) =>
      value.clamp(min, max);

  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        'Learning is Everything',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: adaptiveLocal(
            isWide ? width * 0.035 : width * 0.07,
            20,
            36,
          ),
          color: Colors.black,
        ),
      ),
      SizedBox(height: adaptiveLocal(height * 0.015, 10, 25)),
      Text(
        'Learning with pleasure with CodeAlpha,\nwhenever you are!',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: adaptiveLocal(
            isWide ? width * 0.018 : width * 0.04,
            14,
            20,
          ),
          color: Colors.black87,
        ),
      ),
      SizedBox(height: adaptiveLocal(height * 0.06, 30, 60)),

      // Button (keeps reasonable size on web and mobile)
      GestureDetector(
        onTapDown: (d) {
          // find stateful ancestor to set isTapped — keep original behavior by using InkWell in a real refactor.
        },
        onTapUp: (d) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (c) => MainMenu()));
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: adaptiveLocal(height * 0.065, 45, 60),
          width: adaptiveLocal(width * (isWide ? 0.5 : 0.7), 220, 360),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.orange,
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8.0,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: DefaultTextStyle(
            style: TextStyle(
              fontSize: adaptiveLocal(width * 0.045, 16, 22),
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            child: AnimatedTextKit(
              repeatForever: true,
              animatedTexts: [
                TyperAnimatedText('Get Started'),
                TyperAnimatedText('Take Your Quiz'),
              ],
            ),
          ),
        ),
      ),
      SizedBox(height: adaptiveLocal(height * 0.05, 25, 50)),
    ],
  );
}
