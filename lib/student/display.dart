import 'package:flutter/material.dart';
import 'package:rent_app/student/data.dart';

class DisplayScreen extends StatefulWidget {
  const DisplayScreen({super.key});

  @override
  State<DisplayScreen> createState() => _DisplayScreenState();
}


class _DisplayScreenState extends State<DisplayScreen> {

  List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.white,
    Colors.amber,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListViewBuilder"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final firstLetter = contact.name[0] . toUpperCase();
          final color = colors[index % colors.length];
          return ListTile(
            title: Text(contact.name),
            subtitle: Text(contact.phoneNUmber),
            leading: CircleAvatar(
              backgroundColor: color,
              child: 
              Text(
                firstLetter,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                
              },
              icon: Icon(Icons.call),
            ),
          );
        },
        ),
    );
  }
}