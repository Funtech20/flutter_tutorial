import 'package:flutter/material.dart';
import 'package:rent_app/home/my_bank/datamodel.dart';

class ListViewBuilderScreen extends StatefulWidget {
  const ListViewBuilderScreen({super.key});

  @override
  State<ListViewBuilderScreen> createState() => _ListViewBuilderScreenState();
}

class _ListViewBuilderScreenState extends State<ListViewBuilderScreen> {
  List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.yellow,
    Colors.cyan,
    Colors.pink,
    Colors.teal,
    Colors.lime,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Contacts')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final firstLetter = contact.name[0].toUpperCase();
          final color = colors[index % colors.length]; // Cycle through colors
          return ListTile(
            selected: index == 4 ? true : false,
            selectedColor: Colors.amber,
            title: Text(
              contact.name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            subtitle: Text(contact.phoneNumber, style: TextStyle(fontSize: 16)),
            leading: CircleAvatar(
              backgroundColor: color,
              child: Text(
                firstLetter,
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                print('Calling .....');
              },
              icon: Icon(Icons.call),
            ),
          );
        },
      ),
    );
  }
}
