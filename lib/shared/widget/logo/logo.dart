import 'package:flutter/material.dart';

class QLogo extends StatelessWidget {
  const QLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipOval(
        child: Image.asset(
          'assets/icon/logo.png',
          width: 96, // Adjust the size as needed
          height: 96,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
