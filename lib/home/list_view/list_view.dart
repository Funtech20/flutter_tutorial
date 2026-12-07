import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List View', style: TextStyle(fontSize: 20)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        // scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16.0),
        children: [
          //Contacts List
          ListTile(
            leading: Icon(Icons.person),
            title: Text('John Doe'),
            subtitle: Text('555-555-5555'),
            trailing: IconButton(
              icon: Icon(Icons.call),
              onPressed: () {
                // Handle call action
                //   print('Calling John Doe...');
              },
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Jane Doe'),
            subtitle: Text('555-555-5555'),
            trailing: Icon(Icons.call),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('John Smith'),
            subtitle: Text('555-555-5555'),
            trailing: Icon(Icons.call),
          ),

          // Daily Tasks
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBB4LQTn0vRq4ydPLp-uTj_lEUHOHYWUU18JlCq5KuMw&s=10',
              ),
            ),
            title: Text('Go to Gym'),
            subtitle: Text('Go to Gym at 6:00 AM'),
            trailing: Icon(Icons.fitness_center),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBB4LQTn0vRq4ydPLp-uTj_lEUHOHYWUU18JlCq5KuMw&s=10',
              ),
            ),
            title: Text('Go to College'),
            subtitle: Text('Go to College at 8:00 AM'),
            trailing: Icon(Icons.school),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBB4LQTn0vRq4ydPLp-uTj_lEUHOHYWUU18JlCq5KuMw&s=10',
              ),
            ),
            title: Text('Go to Office'),
            subtitle: Text('Go to Office at 11:00 AM'),
            trailing: Icon(Icons.work),
          ),
        ],
      ),
    );
  }
}
