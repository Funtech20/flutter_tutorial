import 'package:flutter/material.dart';

class ContainerPage extends StatefulWidget {
  const ContainerPage({super.key});

  @override
  State<ContainerPage> createState() => _ContainerPageState();
}

class _ContainerPageState extends State<ContainerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Container', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Container(
                color: Colors.blue,
                //  height: 80,
                //  padding: EdgeInsets.all(8),
                child: Column(
                  children: [
                    Icon(Icons.phone, color: Colors.white),
                    Text(
                      'Phone number',
                      style: TextStyle(backgroundColor: Colors.white),
                    ),
                    Text(
                      'Phone number of one of number',
                      style: TextStyle(backgroundColor: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
