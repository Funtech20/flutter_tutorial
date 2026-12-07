import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';



class Stackcont extends StatefulWidget {
  const Stackcont({super.key});

  @override
  State<Stackcont> createState() => _StackcontState();
}

class _StackcontState extends State<Stackcont> {
// Variable Counter 
  num _counter = 0;

  // Function for increment by 2
  void _incrementCounter() {
    setState(() {
      _counter+=2;
    });
  }

  // Function for decrement
  void _decrementCounter() {
    setState(() {
      if( _counter > 0) {
        _counter-=2;
      }
    });
  }
    

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Text("StackCounter"),
      backgroundColor: Color.fromARGB(141, 46, 196, 83),
      centerTitle: true,
    ),
    body: Column(
      children: [
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              height: 150,
              decoration: const BoxDecoration(
                color: Color.fromARGB(195, 25, 95, 20),
                image: DecorationImage(
                  image: AssetImage("images/bck.jpg"),
                  fit: BoxFit.cover
                )
              ),
            ),
            Positioned(
              bottom: -60,
              left: 20,
              child: 
              Container(
                width: 120,
                height: 120,
                decoration:  BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage("images/tunde.jpg"),
                    fit: BoxFit.cover,
                  ),
                  color: Color.fromARGB(255, 109, 201, 101),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4)
                ),
              ),
            ),
            Positioned(
              bottom: -60,
              left: 100,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(111, 13, 182, 112),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Icon(Iconsax.edit, size: 25, color: Colors.white,),
              ),
            ),
            // Details
            Positioned(
              bottom: -60,
              left: 160,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Abioye Tunde",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                  Text(
                    "abioye@gmail.com",style: TextStyle(
                      fontSize: 16, color: Colors.grey,
                    ),
                  ),
                ],
              )
            )
          ],
        
        ),
        SizedBox(height: 100),

        // Counter Section
                      Center(
                child: Text(
                  "$_counter",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 100,
                    color: Colors.teal,
                  ),
                ),
              ),

              Spacer(),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FloatingActionButton(
                      backgroundColor: Colors.redAccent,
                      onPressed: () {
                        _decrementCounter();
                      },
                      child: Icon(Iconsax.minus, color: Colors.white),
                    ),

                                  // Reset Button
                    FloatingActionButton(
                      backgroundColor: Colors.orange,
                      onPressed: () {
                        setState(() {
                          _counter = 0;
                        });
                      },
                      child: Icon(Iconsax.refresh, color: Colors.white),
                    ),

                    FloatingActionButton(
                      backgroundColor: Colors.teal,
                      onPressed: () {
                        _incrementCounter();
                      },
                      child: Icon(Iconsax.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
      ],
    ),
    );
  }
}