import 'package:flutter/material.dart';
import 'stateless_page.dart';
import 'stateful_page.dart';

class HomePage extends StatelessWidget {

  Widget buildMenuCard(BuildContext context, String title, String desc, IconData icon, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Colors.indigo),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text(desc, style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Main Menu")),
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pilih Menu", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Silakan pilih halaman", style: TextStyle(color: Colors.grey)),

            SizedBox(height: 20),

            buildMenuCard(
              context,
              "Stateless Page",
              "Halaman UI statis",
              Icons.pages,
              StatelessPage(),
            ),

            buildMenuCard(
              context,
              "Stateful Page",
              "Halaman interaktif (counter)",
              Icons.touch_app,
              StatefulPage(),
            ),
          ],
        ),
      ),
    );
  }
}