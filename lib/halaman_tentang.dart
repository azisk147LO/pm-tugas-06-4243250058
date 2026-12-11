import 'package:material_ui/material_ui.dart';

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Wisata Sumatera Utara', style: teks.headlineSmall),
          const SizedBox(height: 16),
          const Text(
            'Aplikasi ini dibuat sebagai Tugas Rutin 6 mata kuliah Pemrograman Mobile. '
            'Menampilkan berbagai destinasi wisata populer di Sumatera Utara.',
          ),
          const SizedBox(height: 24),
          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Disusun oleh: Azis Kurniadi'),
            subtitle: Text('NIM: 4243250058'),
          ),
          const ListTile(
            leading: Icon(Icons.school_outlined),
            title: Text('Program Studi Ilmu Komputer'),
            subtitle: Text('Fakultas MIPA - Universitas Negeri Medan'),
          ),
        ],
      ),
    );
  }
}