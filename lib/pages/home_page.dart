import 'package:flutter/material.dart';
import 'bottom_nav_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ini Home Page',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke BottomNavPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BottomNavPage(),
                  ),
                );
              },
              child: const Text('Ke Bottom Navigation Page'),
            ),
          ],
        ),
      ),
    );
  }
}
