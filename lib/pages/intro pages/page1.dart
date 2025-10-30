import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            SizedBox(height: 150),
            Image.asset('assets/images/welcome.png'),
            SizedBox(height: 100),
            Text(
              'Capture Moments',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text(
              'Use your camera to capture beautiful photos \n \t \t \t \t\t \t \t \t\t\tdirectly inside the app.',
            ),
          ],
        ),
      ],
    );
  }
}
