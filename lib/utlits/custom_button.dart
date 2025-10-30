import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback callFunction;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.callFunction,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: callFunction,
      child: Container(
        color: Colors.amber,
        height: size.height * 0.1,
        width: size.width * 0.8,
        child: Center(
          child: Text(
            buttonName,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
