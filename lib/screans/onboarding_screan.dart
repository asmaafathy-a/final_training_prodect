import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:final_project/constants.dart';
import 'package:final_project/screans/login_screan.dart';
import 'package:flutter/material.dart';

class OnboardingScrean extends StatelessWidget {
  const OnboardingScrean({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              children: [
                Spacer(),

                AnimatedTextKit(
                  animatedTexts: [
                    ColorizeAnimatedText(
                      'welcome',
                      textStyle: TextStyle(fontSize: 40),
                      colors: [
                        Colors.white,
                        Colors.blue,
                        Colors.green,
                        Colors.yellow,
                        Colors.red,
                      ],
                    ),
                  ],
                  repeatForever: true,
                  isRepeatingAnimation: true,
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScrean()),
                    );
                  },
                  child: Text('Get Started'),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
