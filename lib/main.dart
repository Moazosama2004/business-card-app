import 'package:flutter/material.dart';

void main() {
  runApp(BusinessCardApp());
}

class BusinessCardApp extends StatelessWidget {
  const BusinessCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.black,
              radius: 100,
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/images/moaz.jpg'),
                radius: 98,
              ),
            ),
            Text(
              'Muaz Osama',
              style: TextStyle(
                color: Colors.black,
                fontSize: 32,
                fontFamily: 'Pacifico',
              ),
            ),
            Text('Flutter Developer'),
            Divider(thickness: 2),
            Container(
              child: Row(
                children: [Icon(Icons.phone), SizedBox(width: 15)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
