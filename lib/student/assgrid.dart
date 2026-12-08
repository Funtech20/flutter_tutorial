import 'package:flutter/material.dart';

class Pract extends StatefulWidget {
  const Pract({super.key});

  @override
  State<Pract> createState() => _PractState();
}

class _PractState extends State<Pract> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GridView",
        style: TextStyle(
          color: Colors.blueGrey,
          fontSize: 20,
          fontFamily: "Roboto",
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
      ),
      // Body
      body: GridView.count(mainAxisSpacing: 10, crossAxisSpacing: 10,
        crossAxisCount: 3,
        children: [
          Image.asset("assets/images/bck.jpg"),
          Image.asset("assets/images/bg1.png"),
          Image.asset("assets/images/bg2.png"),
          Image.asset("assets/images/ima1.png"),
          Image.asset("assets/images/profile.png"),
          Image.asset("assets/images/tunde.jpg"),
        ],
      ),
      backgroundColor: Colors.blueGrey,
    );
  }
}