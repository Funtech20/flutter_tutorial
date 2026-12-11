import 'package:flutter/material.dart';
import 'package:rent_app/home/my_bank/dashboard.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      drawer: Drawer(
        surfaceTintColor: Colors.redAccent.shade700,
        shape: Border.all(style: BorderStyle.solid),
        width: 250,
        backgroundColor: Colors.blueGrey,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: ListView(
            children: [
              Align(
                alignment: AlignmentGeometry.topEnd,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.exit_to_app,
                    color: Colors.redAccent.shade400,
                  ),
                ),
              ),
              DrawerHeader(
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(color: Colors.redAccent),
                child: ListTile(
                  leading: CircleAvatar(),
                  title: Text('My name'),
                  subtitle: Text('mygmail.com'),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DrawerScreen()),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.dashboard),
                title: Text('Dashborad'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DashboardScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      //endDrawer: Drawer(),
    );
  }
}
