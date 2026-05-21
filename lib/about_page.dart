import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('About'),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Center(
              child: Icon(
                Icons.smart_toy_outlined,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Tentang Aplikasi',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Aplikasi ini dibangun dengan Flutter dan didukung oleh kecerdasan buatan (AI) '
              'untuk memberikan pengalaman pengguna yang lebih cerdas dan responsif.',
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 24),
            Text(
              'Apa itu AI?',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Kecerdasan Buatan (Artificial Intelligence / AI) adalah simulasi proses kecerdasan '
              'manusia oleh mesin, terutama sistem komputer. AI memungkinkan mesin untuk belajar '
              'dari pengalaman, menyesuaikan diri dengan masukan baru, dan melakukan tugas-tugas '
              'yang biasanya memerlukan kecerdasan manusia.',
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 24),
            Text(
              'Kemampuan AI dalam Aplikasi',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _FeatureItem(
              icon: Icons.psychology,
              title: 'Pemrosesan Bahasa Alami',
              description: 'Memahami dan menghasilkan teks seperti manusia.',
            ),
            _FeatureItem(
              icon: Icons.auto_fix_high,
              title: 'Otomatisasi Cerdas',
              description: 'Mengotomatiskan tugas berulang dengan presisi tinggi.',
            ),
            _FeatureItem(
              icon: Icons.insights,
              title: 'Analisis Data',
              description: 'Menganalisis pola dan menghasilkan wawasan bermakna.',
            ),
            _FeatureItem(
              icon: Icons.chat_bubble_outline,
              title: 'Asisten Virtual',
              description: 'Memberikan bantuan kontekstual secara real-time.',
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Versi 1.0.0 — Dibuat dengan Flutter & AI',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          ),
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
