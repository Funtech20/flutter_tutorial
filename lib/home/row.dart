import 'package:flutter/material.dart';

class RowPage extends StatefulWidget {
  const RowPage({super.key});

  @override
  State<RowPage> createState() => _RowPageState();
}

class _RowPageState extends State<RowPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Row Page'), centerTitle: true),
      body: SizedBox(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: .center,
          // crossAxisAlignment: .center,
          children: [
            for (int i = 1; i < 10; i++)
              Flexible(
                fit: FlexFit.tight,
                child: Icon(Icons.star, color: Colors.yellow),
              ),

            Icon(Icons.star_border, color: Colors.yellow),
          ],
        ),
      ),
    );
  }
}
