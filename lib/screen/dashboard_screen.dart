import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB), // abu putih modern
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Dashboard',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER
            const Text(
              'Halo, Aldo 👋',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Ringkasan aktivitas hari ini',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// CARD DATA (GRID)
            Row(
              children: [
                _infoCard(
                  title: 'Laporan',
                  value: '12',
                  icon: Icons.assignment,
                  color: Colors.blue,
                ),
                const SizedBox(width: 12),
                _infoCard(
                  title: 'Diproses',
                  value: '5',
                  icon: Icons.sync,
                  color: Colors.orange,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                _infoCard(
                  title: 'Selesai',
                  value: '7',
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
                const SizedBox(width: 12),
                _infoCard(
                  title: 'User',
                  value: '120',
                  icon: Icons.people,
                  color: Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// GRAFIK SEDERHANA
            const Text(
              'Statistik Mingguan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              height: 180,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _bar(80),
                  _bar(120),
                  _bar(60),
                  _bar(140),
                  _bar(100),
                  _bar(90),
                  _bar(130),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// CARD INFO
  Widget _infoCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  /// BAR GRAFIK
  Widget _bar(double height) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        height: height,
        decoration: BoxDecoration(
          color: Colors.blue.shade400,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
