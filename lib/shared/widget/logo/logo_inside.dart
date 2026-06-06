import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class QLogoInside extends StatelessWidget {
  const QLogoInside({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String? name = LoginController.instance.users?.name;
    String? email = LoginController.instance.users?.email;
    return Column(
      children: [
        Center(
          child: ClipOval(
            child: Image.asset(
              'assets/icon/logo.png',
              width: 96, // Adjust the size as needed
              height: 96,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(
          height: 6.0,
        ),
        Text(
          name.toString(),
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        Text(
          email.toString(),
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.0,
          ),
        ),
      ],
    );
  }
}
