import 'package:material_ui/material_ui.dart';

/// Model data destinasi wisata (Spesifikasi 1)
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kota,
    required this.kategori,
    required this.deskripsi,
    required this.harga,
    required this.ikon,
    required this.warna,
  });

  final int id;
  final String nama;
  final String kota;
  final String kategori;
  final String deskripsi;
  final String harga; // Bisa "Rp50.000" atau "Gratis"
  final IconData ikon;
  final Color warna;
}

/// 6 Data Wisata Sumatera Utara
const daftarDestinasi = <Destinasi>[
  Destinasi(id: 1, nama: 'Danau Toba', kota: 'Samosir', kategori: 'Alam', deskripsi: 'Danau vulkanik terbesar di Asia Tenggara dengan Pulau Samosir di tengahnya.', harga: 'Rp10.000', ikon: Icons.water, warna: Color(0xFF0288D1)),
  Destinasi(id: 2, nama: 'Bukit Lawang', kota: 'Langkat', kategori: 'Alam', deskripsi: 'Pintu gerbang Taman Nasional Gunung Leuser, habitat orangutan Sumatera.', harga: 'Rp20.000', ikon: Icons.park, warna: Color(0xFF388E3C)),
  Destinasi(id: 3, nama: 'Istana Maimun', kota: 'Medan', kategori: 'Sejarah', deskripsi: 'Istana Kesultanan Deli dengan arsitektur perpaduan Melayu, Islam, Spanyol, dan Italia.', harga: 'Rp15.000', ikon: Icons.castle, warna: Color(0xFFFBC02D)),
  Destinasi(id: 4, nama: 'Berastagi', kota: 'Karo', kategori: 'Alam', deskripsi: 'Kota dataran tinggi yang sejuk, terkenal dengan buah-buahan dan Gunung Sibayak.', harga: 'Gratis', ikon: Icons.landscape, warna: Color(0xFF7CB342)),
  Destinasi(id: 5, nama: 'Air Terjun Sipiso-piso', kota: 'Karo', kategori: 'Alam', deskripsi: 'Salah satu air terjun tertinggi di Indonesia dengan ketinggian 120 meter.', harga: 'Rp10.000', ikon: Icons.water_drop, warna: Color(0xFF039BE5)),
  Destinasi(id: 6, nama: 'Masjid Raya Al-Mashun', kota: 'Medan', kategori: 'Sejarah', deskripsi: 'Masjid bersejarah dengan arsitektur Timur Tengah, Spanyol, dan India.', harga: 'Gratis', ikon: Icons.mosque, warna: Color(0xFF5E35B1)),
];

/// Fungsi bantu mencari destinasi berdasarkan ID
Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}