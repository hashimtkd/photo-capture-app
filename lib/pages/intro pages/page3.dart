import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 90),
        Image.asset('assets/images/gallery (2).png'),
        SizedBox(height: 20),
        Column(
          children: [
            Text(
              'View & Manage',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text(
              'Sort, view, and organize your photos easily  \n \t \t \t \t\t  \t\t— everything in one place',
            ),
          ],
        ),
      ],
    );
  }
}
