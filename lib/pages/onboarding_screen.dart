import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/home.dart';
import 'package:flutter_application_1/pages/intro%20pages/page1.dart';
import 'package:flutter_application_1/pages/intro%20pages/page2.dart';
import 'package:flutter_application_1/pages/intro%20pages/page3.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardinScreen extends StatefulWidget {
  const OnboardinScreen({super.key});

  @override
  State<OnboardinScreen> createState() => _OnboardinScreenState();
}

class _OnboardinScreenState extends State<OnboardinScreen> {
  final pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            PageView(
              controller: pageController,
              children: const [Page1(), Page2(), Page3()],
            ),
            Container(
              alignment: Alignment(0.0, 0.75),
              child: SmoothPageIndicator(
                controller: pageController,
                count: 3,
                onDotClicked: (index) => pageController.animateToPage(
                  index,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.ease,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) {
                    return HomePage();
                  },
                ),
              ),
              child: Container(
                alignment: Alignment(0.80, -0.95),
                child: Text('Skip >>'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
