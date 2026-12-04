import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class StackScreen extends StatefulWidget {
  const StackScreen({super.key});

  @override
  State<StackScreen> createState() => _StackScreenState();
}

class _StackScreenState extends State<StackScreen> {
  // varaible for counting
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Stack'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          //Profile section
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 150,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 145, 183, 214),
                  image: DecorationImage(
                    image: AssetImage('assets/images/bg2.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: -60,
                left: 20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: AssetImage('assets/images/ima1.png'),
                      fit: BoxFit.cover,
                    ),
                    color: const Color.fromARGB(255, 149, 143, 143),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                ),
              ),
              //open icon
              Positioned(
                bottom: -60,
                left: 100,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                  child: Icon(Iconsax.edit, size: 25, color: Colors.white),
                ),
              ),
              // Profile details
              Positioned(
                bottom: -60,
                left: 160,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      'john.doe@example.com',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 30), // Add spacing below the profile section
          Divider(height: 80, thickness: 1, color: Colors.blue[300]),
          SizedBox(height: 100),
          Center(
            child: Text(
              '$_counter',
              style: TextStyle(fontSize: 100, fontWeight: FontWeight.bold),
            ),
          ),
          Spacer(), // Add spacing below the divider
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 20.0,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    _decrementCounter();
                  },
                  child: Icon(Iconsax.minus),
                ),
                FloatingActionButton(
                  onPressed: () {
                    _incrementCounter();
                  },
                  child: Icon(Icons.add),
                ),
              ],
            ),
          ), // setting section
        ],
      ),
    );
  }

  //function for incrementing the counter
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  //function for decrementing the counter
  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }
}
