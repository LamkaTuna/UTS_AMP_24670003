import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  ProfilePage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profil")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/avatar.png'), // gambar dummy
            ),
            SizedBox(height: 16),
            Text(username, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("NIM: 24670003"),
            Text("Email: $username@gmail.com"),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Prodi: Informatika  "),
                Text("Semester: 1"),
              ],
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Kembali ke Dashboard"),
            )
          ],
        ),
      ),
    );
  }
}
