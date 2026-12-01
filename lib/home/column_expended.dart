import 'package:flutter/material.dart';

class ColumnExpended extends StatefulWidget {
  const ColumnExpended({super.key});

  @override
  State<ColumnExpended> createState() => _ColumnExpendedState();
}

class _ColumnExpendedState extends State<ColumnExpended> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expanded Column'),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      body: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: List.generate(
          50,
          (index) => Flexible(
            fit: FlexFit.loose,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 186, 23, 23),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
