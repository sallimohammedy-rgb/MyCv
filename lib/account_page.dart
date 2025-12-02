import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      appBar: AppBar(
        title: const Text("Account"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: const Center(
        child: CircleAvatar(
          radius: 55,
          backgroundColor: Colors.white,
          child: Icon(
            Icons.person,
            color: Colors.deepPurple,
            size: 70,
          ),
        ),
      ),
    );
  }
}
