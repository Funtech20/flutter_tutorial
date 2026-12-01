import 'package:flutter/material.dart';

class Assgment extends StatelessWidget {
  const Assgment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            for (int i = 1; i < 6; i++)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: .center,
                  mainAxisAlignment: .spaceAround,
                  children: [
                    for (int i = 1; i < 6; i++)
                      Container(
                        color: const Color.fromARGB(255, 19, 60, 157),
                        padding: EdgeInsets.all(20),
                        child: Text(i.toString()),
                      ),
                  ],
                ),
              ),
            SizedBox(height: 10),
            Row(
              children: [
                for (int i = 1; i < 6; i++)
                  Container(
                    color: Colors.red,
                    padding: EdgeInsets.all(20),
                    child: Text(i.toString()),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
