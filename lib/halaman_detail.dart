import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'data.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});
  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    
    // Spesifikasi 3: Handle ID tidak dikenal
    if (d == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Destinasi tidak ditemukan')),
        body: Center(
          child: FilledButton(
            onPressed: () => context.go('/'),
            child: const Text('Kembali ke daftar'),
          ),
        ),
      );
    }

    final teks = Theme.of(context).textTheme;

    // Spesifikasi 4: Stack untuk label kategori di atas gambar
    final gambar = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: d.warna.withValues(alpha: 0.15)),
          const Positioned.fill(
            child: Icon(Icons.image_outlined, size: 120, color: Colors.black26),
          ),
          Positioned(
            top: 16,
            left: 16,
            child: Chip(label: Text(d.kategori)),
          ),
        ],
      ),
    );

    final info = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(d.nama, style: teks.headlineSmall),
          const SizedBox(height: 8),
          Text(d.kota, style: teks.titleMedium),
          const SizedBox(height: 16),
          Text(d.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Spesifikasi 4: Susunan berbeda layar sempit vs lebar
          if (constraints.maxWidth >= 700) {
            // Lebar: berdampingan
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: gambar),
                Expanded(child: SingleChildScrollView(child: info)),
              ],
            );
          }
          // Sempit: vertikal
          return ListView(children: [gambar, info]);
        },
      ),
    );
  }
}