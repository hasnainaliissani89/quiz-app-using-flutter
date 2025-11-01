import 'package:flutter/material.dart';

class QuestionWidget extends StatelessWidget {
  final String question;
  final List<String> options;
  final Function(String) onOptionSelected;

  QuestionWidget({
    required this.question,
    required this.options,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Use LayoutBuilder to make the widget responsive
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final isWide = maxWidth >= 800;

        // Calculate container width based on screen size
        final containerWidth = isWide
            ? maxWidth *
                  0.6 // 60% of width on web
            : maxWidth * 0.8; // 80% of width on mobile

        // Adjust font sizes based on screen width
        final questionFontSize = isWide ? 28.0 : 24.0;
        final optionFontSize = isWide ? 20.0 : 18.0;

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 40.0 : 20.0,
                vertical: 20.0,
              ),
              child: Text(
                question,
                style: TextStyle(
                  fontSize: questionFontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            ...options.map(
              (option) => Semantics(
                button: true,
                label: 'Option: $option',
                child: InkWell(
                  onTap: () => onOptionSelected(option),
                  borderRadius: BorderRadius.circular(isWide ? 40 : 30),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 8.0,
                      horizontal: isWide ? 40.0 : 16.0,
                    ),
                    child: Container(
                      width: containerWidth,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 125, 114, 226),
                        borderRadius: BorderRadius.circular(isWide ? 40 : 30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: Offset(0, 0),
                            blurRadius: 20,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: isWide ? 16.0 : 13.0,
                          horizontal: isWide ? 24.0 : 16.0,
                        ),
                        child: Text(
                          option,
                          style: TextStyle(
                            fontSize: optionFontSize,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
