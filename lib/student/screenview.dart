import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:rent_app/student/assgrid.dart';
import 'package:rent_app/student/display.dart';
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
        title: Text(
          "FootBall News",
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
          return Padding(
            padding: const EdgeInsets.all(12.0),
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
                SizedBox(height: 10),
                Text.rich(
                  TextSpan(
                    text:
                        '${posts[index].contentText} ', // Added a trailing space
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      // WidgetSpan(
                      //   child: TextButton(
                      //     onPressed: () {},
                      //     child: Text('More Details'),
                      //   ),
                      // ),
                      TextSpan(
                        text: 'Click here',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DisplayScreen(),
                              ),
                              (route) => false,
                            );
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Image.asset(posts[index].contentImage),
              ],
            ),
          );
        },
      ),
    );
  }
}
