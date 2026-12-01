import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.menu_book_rounded, size: 64, color: Colors.teal),
                SizedBox(height: 12),
                Text(
                  'Nurul Quran',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Aplikasi Al-Quran digital berbasis Flutter yang memuat daftar 114 surah, bacaan ayat, serta manajemen sesi pengguna.',
                  textAlign: TextAlign.center,
                  style: TextStyle(height: 1.4),
                ),
                SizedBox(height: 20),
                Divider(),
                SizedBox(height: 12),
                Text(
                  'Copyright by jajang nurjaman_24552011012',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}