import 'package:flutter/material.dart';
import 'package:rent_app/student/socialdata.dart';

class ScreenShow extends StatefulWidget {
  const ScreenShow({super.key});

  @override
  State<ScreenShow> createState() => _ScreenShowState();
}

class _ScreenShowState extends State<ScreenShow> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("FootBall News",
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      // Body
    body: ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(posts[index].userImage),
                ),
                title: Text(posts[index].username),
                subtitle: Text(posts[index].timeStamp),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.all(8.0),
                child: Text(posts[index].contentText),
                ),
                Image.asset(posts[index].contentImage)
            ],
          ),
        );
      },),
    );
  }
}