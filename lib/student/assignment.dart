import 'package:flutter/material.dart';

class Practice extends StatefulWidget {
  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}

class _PracticeState extends State<Practice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List View",
        style: TextStyle(
          color: Colors.white,
          fontFamily: "Gamau",
          fontSize: 20
        ),
        ),backgroundColor: Colors.amberAccent,
      ),

      // List View
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Abioye Tunde"),
            subtitle: Text("081-496-0117"),
            trailing: Icon(Icons.call,),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Adeola John"),
            subtitle: Text("091-234-5678"),
            trailing: Icon(Icons.call),
          ),
          ListTile( 
            leading: CircleAvatar(
              backgroundImage: AssetImage("assets/images/tunde.jpg"),
            ),
            title: Text('Abodunrin John'),
            subtitle: Text("091-345-6789"),
            trailing: Icon(Icons.call),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Mayowa Josh"),
            subtitle: Text("091-234-5679"),
            trailing: IconButton(
              onPressed: () {
                // print("Calling.....");
              },
              icon: Icon(Icons.call),
            ),
          )
        ],
      ) ,
    );
  }
}