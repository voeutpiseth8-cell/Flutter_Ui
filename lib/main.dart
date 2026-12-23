import 'package:avatar/pages/Home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FluttterGen32());
}

class FluttterGen32 extends StatelessWidget {
  const FluttterGen32({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      debugShowCheckedModeBanner: false,
      home: Homescreen(),
    );
  }
}
