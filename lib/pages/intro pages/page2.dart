import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        SizedBox(height: 60),
        Image.asset('assets/images/capture.png'),
        SizedBox(height: 50),
        Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                'Keep Memories Safe',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              Text(
                'All your photos are saved in your personal\n \t\t app gallery — accessible anytime',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
