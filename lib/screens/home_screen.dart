import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:shared_preferences/shared_preferences.dart';
import 'about_screen.dart';
import 'login_screen.dart';
import 'surah_detail_screen.dart';


class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  Widget _buildSurahListTab() {
    final totalSurah = quran.totalSurahCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          color: Colors.teal.withValues(alpha: 0.1),
          padding: const EdgeInsets.all(16),
          child: Text(
            'Assalamu\'alaikum, ${widget.userName} ($totalSurah Surah tersedia)',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: totalSurah,
            itemBuilder: (context, index) {
              final surahNumber = index + 1;
              final surahName = quran.getSurahName(surahNumber);
              final arabicName = quran.getSurahNameArabic(surahNumber);
              final verseCount = quran.getVerseCount(surahNumber);

              return ListTile(
                leading: CircleAvatar(child: Text('$surahNumber')),
                title: Text(surahName),
                subtitle: Text('$verseCount Ayat'),
                trailing: Text(
                  arabicName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                    builder: (_) => SurahDetailScreen(surahNumber: surahNumber),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildSurahListTab(),
      const AboutScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Nurul Quran' : 'About Aplikasi'),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Surah',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
        ],
      ),
    );
  }
}