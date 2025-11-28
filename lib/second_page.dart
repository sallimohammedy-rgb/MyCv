import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String receivedText;

  SecondPage({required this.receivedText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "صفحة ثانية",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Text(
          "النص المستلم: $receivedText",
          style: TextStyle(fontSize: 20, color: Colors.purple),
        ),
      ),
    );
  }
}
