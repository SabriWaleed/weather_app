import 'package:flutter/material.dart';

class HomeInfoPage extends StatelessWidget {
  const HomeInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "There Is No Weather...",
            style: TextStyle(fontSize: 32),
          ),
          Text(
            "Start Searching Now",
            style: TextStyle(fontSize: 30),
          )
        ],
      ),
    );
  }
}
