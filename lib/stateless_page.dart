import 'package:flutter/material.dart';

class StatelessPage extends StatelessWidget {

  Widget buildInfoCard(String title, String desc) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(Icons.info, color: Colors.indigo),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text(desc),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stateless Page")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("Stateless Widget", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),

            Text("Halaman ini tidak berubah selama aplikasi berjalan."),

            SizedBox(height: 20),

            buildInfoCard("Tidak memiliki state", "UI tidak berubah"),
            buildInfoCard("Ringan", "Render cepat"),
            buildInfoCard("Digunakan untuk", "Halaman informasi"),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: Text("Contoh Button"),
            )
          ],
        ),
      ),
    );
  }
}