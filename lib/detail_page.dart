import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String gambar;
  final String deskripsi;

  const DetailPage({
    super.key, 
    required this.judul,
    required this.gambar,
    required this.deskripsi
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 155, 165, 95),
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: const Color.fromARGB(255, 247, 237, 101),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Image.asset(gambar, height: 250),
            SizedBox(height: 20),
            Text(
              judul,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              deskripsi,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}