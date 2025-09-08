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
            // Container(
            //   width: 200,
            //   height: 200,
            //   decoration: BoxDecoration(
            //     color: Colors.red,
            //     borderRadius: BorderRadius.circular(100),
            //   ),
            //   child: Container(
            //     width: 100,
            //     height: 100,
            //     decoration: BoxDecoration(
            //       color: Colors.black,
            //       borderRadius: BorderRadius.circular(100),
            //       image: DecorationImage(
            //         image: AssetImage('assets/images/moaz.jpg'),
            //         fit: BoxFit.cover,
            //       ),
            //     ),
            //   ),
            // ),,
            Text('Muaz Osama'),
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
