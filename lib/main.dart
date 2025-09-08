import 'package:flutter/material.dart';

void main() {
  runApp(const BusinessCardApp());
}

class BusinessCardApp extends StatelessWidget {
  const BusinessCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(backgroundColor: Colors.white, body: HomeView()),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            backgroundColor: Colors.black,
            radius: 100,
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/images/moaz.jpg'),
              radius: 98,
            ),
          ),
          const Text(
            'Muaz Osama',
            style: TextStyle(
              color: Colors.black,
              fontSize: 32,
              fontFamily: 'Pacifico',
            ),
          ),
          Text(
            'Flutter Developer'.toUpperCase(),
            style: const TextStyle(color: Colors.black87),
          ),
          const Divider(thickness: 2, indent: 60, endIndent: 60),

          Card(
            color: Colors.grey[350],
            child: const ListTile(
              leading: Icon(Icons.phone, color: Colors.black),
              title: Text(
                '01553850440',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: Colors.grey[350],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            child: const ListTile(
              leading: Icon(Icons.mail, color: Colors.black),
              title: Text(
                'moazosama204@gmail.com',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(height: 50),
          IconButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.all(16),
            ),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return const ShareBottomSheet();
                },
              );
            },
            icon: const Icon(Icons.share),
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

class ShareBottomSheet extends StatelessWidget {
  const ShareBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      {"icon": Icons.link, "label": "Copy Link"},
      {"icon": Icons.facebook, "label": "Facebook"},
      // {"icon": Icons.whatsapp, "label": "WhatsApp"},
      {"icon": Icons.telegram, "label": "Telegram"},
      {"icon": Icons.email, "label": "Email"},
    ];

    return SizedBox(
      height: 250,
      child: Column(
        children: [
          // drag handle
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 4,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // options grid
          Expanded(
            child: GridView.builder(
              itemCount: options.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.8,
                  ),
              itemBuilder: (context, index) {
                final opt = options[index];
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.black,
                      child: Icon(
                        opt["icon"] as IconData,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      opt["label"] as String,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                );
              },
            ),
          ),

          // cancel button
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(45),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
          ),
        ],
      ),
    );
  }
}
