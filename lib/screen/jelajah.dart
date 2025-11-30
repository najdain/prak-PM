import 'package:flutter/material.dart';

class JelajahScreen extends StatelessWidget {
  const JelajahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Text("Ini Halaman Jelajah",
            style: TextStyle(
                color: Colors.white,
                fontSize: 25
            ),
          )
      ),
    );
  }
}
