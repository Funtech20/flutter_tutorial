import 'package:flutter/material.dart';
import 'package:rent_app/home/my_bank/dashboard.dart';
import 'package:rent_app/home/useful_widget.dart/drawer.dart';
import 'package:rent_app/home/useful_widget.dart/drawer_nav.dart';
import 'package:rent_app/student/screenview.dart';

class PopupScreen extends StatefulWidget {
  const PopupScreen({super.key});

  @override
  State<PopupScreen> createState() => _PopupScreenState();
}

class _PopupScreenState extends State<PopupScreen> {
  int? _popupIndex;
  Widget menuItem() {
    switch (_popupIndex) {
      case 1:
        return const Center(child: Text('Home Screen'));
      case 2:
        return const Center(child: Text('Profile Screen'));
      case 3:
        return const Center(child: Text('Status Screen'));
      case 4:
        return const Center(child: Text('Settings Screen'));
      default:
        return const Center(child: Text('Invalid menu item'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: SafeArea(
        maintainBottomViewPadding: true,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade700,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    PopupMenuButton<int>(
                      onOpened: () {
                        print('Menu item open ');
                      },
                      onSelected: (value) {
                        setState(() {
                          _popupIndex = value;
                        });
                      },
                      menuPadding: EdgeInsets.zero,
                      offset: Offset(10, 40),
                      icon: Icon(Icons.menu),
                      iconColor: Colors.white,
                      iconSize: 25,
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          enabled: false,
                          child: Row(
                            children: [
                              const CircleAvatar(),
                              const SizedBox(width: 10),
                              const Column(
                                mainAxisAlignment: .start,
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'Ayomikun',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text('mygmail.com'),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(thickness: 5),
                        PopupMenuItem(
                          value: 1,
                          child: ListTile(
                            title: Text('Home'),
                            leading: Icon(Icons.home),
                          ),
                        ),
                        PopupMenuItem(
                          value: 2,
                          child: ListTile(
                            title: Text('Profile'),
                            leading: Icon(Icons.power_off_outlined),
                          ),
                        ),
                        PopupMenuItem(
                          value: 3,
                          child: ListTile(
                            title: Text('Status'),
                            leading: Icon(Icons.stadium_sharp),
                          ),
                        ),
                        PopupMenuItem(
                          value: 4,
                          child: ListTile(
                            title: Text('Settings'),
                            leading: Icon(Icons.settings),
                          ),
                        ),
                      ],
                    ),
                    PopupMenuButton<String>(
                      offset: Offset(-5, 50),
                      onSelected: (value) {
                        if (value == 'profile') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DashboardScreen(),
                            ),
                          );
                        } else if (value == 'setting') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ScreenShow(),
                            ),
                          );
                        } else if (value == 'drawer2') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DrawerNavScreen(),
                            ),
                          );
                        } else if (value == 'drawer') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DrawerScreen(),
                            ),
                          );
                        } else if (value == 'logout') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Do you want to logout?'),
                              backgroundColor: Colors.red.shade400,
                              duration: Duration(seconds: 3),
                              closeIconColor: Colors.white,
                              showCloseIcon: true,
                              dismissDirection: DismissDirection.endToStart,
                              action: SnackBarAction(
                                label: 'Yes',
                                onPressed: () {
                                  print('try to login');
                                },
                              ),
                            ),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundImage: AssetImage(
                                'assets/images/bruno.jpg',
                              ),
                              backgroundColor: Colors.blueGrey.shade900,
                            ),
                            Icon(Icons.arrow_drop_down, size: 30),
                          ],
                        ),
                      ),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'profile',
                          child: Text('My Profile'),
                        ),
                        PopupMenuItem(value: 'setting', child: Text('Setting')),
                        PopupMenuItem(
                          value: 'drawer',
                          child: Text('My Drawer'),
                        ),
                        PopupMenuItem(
                          value: 'drawer2',
                          child: Text('My Drawer 2'),
                        ),
                        PopupMenuItem(value: 'logout', child: Text('Logout')),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50),
              menuItem(),
            ],
          ),
        ),
      ),
    );
  }
}
