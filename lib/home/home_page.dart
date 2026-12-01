import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(56, 12, 154, 164),
      appBar: AppBar(
        title: Text(
          'Home Page',
          style: TextStyle(
            //backgroundColor: Colors.greenAccent,
            color: Colors.white70,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(56, 7, 99, 106),
        centerTitle: true,
        leading: Icon(Icons.person_2, size: 28, color: Colors.white),
        actions: [
          Icon(Icons.notification_add, color: Colors.white, size: 24),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.white, size: 24),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          //   height: double.infinity,
          child: Column(
            mainAxisAlignment: .spaceAround,
            crossAxisAlignment: .center,
            children: [
              // Icon(Icons.star, size: 50),
              // Text('I am learning flutter'),
              // Icon(Icons.star, size: 50),

              //create four differet container
              Container(height: 100, width: 100, color: Colors.blue),
              SizedBox(height: 10),
              Container(height: 100, width: 100, color: Colors.blue),
              SizedBox(height: 10),
              Container(height: 100, width: 100, color: Colors.blue),
              SizedBox(height: 10),
              Container(height: 100, width: 100, color: Colors.blue),
              Container(height: 100, width: 100, color: Colors.blue),
              SizedBox(height: 10),
              Container(height: 100, width: 100, color: Colors.blue),
              SizedBox(height: 10),
              Container(height: 100, width: 100, color: Colors.blue),
              SizedBox(height: 10),
              Container(height: 100, width: 100, color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}
