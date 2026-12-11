# Tugas Rutin 6 — Aplikasi Wisata Sumatera Utara

## 1. Identitas
- **Nama**  : AZIS KURNIADI
- **NIM**   : 4243250058
- **Kelas** : PSIK24C

## 2. Tangkapan Layar
**Halaman Daftar (Mode Ponsel):**
![Daftar Ponsel](./docs/daftar_ponsel.png)

**Halaman Detail (Mode Ponsel):**
![Detail Ponsel](./docs/detail_ponsel.png)

**Halaman Daftar (Mode Tablet):**
![Daftar Tablet](./docs/daftar_tablet.png)

**Halaman Detail (Mode Tablet):**
![Detail Tablet](./docs/detail_tablet.png)

## 3. Penjelasan Keputusan Responsif
Dalam aplikasi Wisata Sumatera Utara ini, saya menerapkan desain responsif menggunakan dua alat utama: MediaQuery dan LayoutBuilder. Saya menggunakan MediaQuery.sizeOf(context) di KerangkaNavigasi karena keputusan untuk mengganti NavigationBar (ponsel) menjadi NavigationRail (tablet) adalah keputusan tingkat aplikasi yang bergantung pada lebar seluruh jendela. Batas 840 dp saya pilih sesuai rekomendasi Material 3 window size classes.

Sebaliknya, saya menggunakan LayoutBuilder di HalamanDaftar dan HalamanDetail karena keputusan tata letak bersifat lokal. Di HalamanDaftar, LayoutBuilder membaca constraints.maxWidth untuk menentukan jumlah kolom grid (2, 3, atau 4 kolom) tanpa perlu mengetahui ukuran layar penuh. Di HalamanDetail, saya menggunakannya untuk mengubah susunan dari vertikal (ListView) menjadi berdampingan (Row) ketika lebar melebihi 700 dp. Pendekatan ini memastikan aplikasi bebas overflow dari lebar 360 dp hingga 1280 dp, dan penggunaan Expanded serta TextOverflow.ellipsis pada teks panjang menjaga agar tata letak tetap rapi di semua ukuran layar.

## 4. Pernyataan Penggunaan AI
Saya menggunakan AI sebagai pendamping belajar untuk memahami perbedaan penggunaan MediaQuery dan LayoutBuilder, serta cara merancang struktur go_router dengan StatefulShellRoute. Seluruh kode saya ketik, uji, dan modifikasi sendiri di VS Code. 