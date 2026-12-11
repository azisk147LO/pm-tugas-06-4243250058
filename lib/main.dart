import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'data.dart';

void main() => runApp(const WisataSumutApp());

// Konfigurasi Router (Spesifikasi 3 & 5)
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
      branches: [
        // Cabang 1: Daftar Destinasi & Detail
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HalamanDaftar(),
              routes: [
                GoRoute(
                  path: 'destinasi/:id', // Path parameter
                  builder: (context, state) {
                    final id = int.tryParse(state.pathParameters['id'] ?? '');
                    return HalamanDetail(destinasi: id == null ? null : cariDestinasi(id));
                  },
                ),
              ],
            ),
          ],
        ),
        // Cabang 2: Tentang
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tentang',
              builder: (context, state) => const HalamanTentang(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class WisataSumutApp extends StatelessWidget {
  const WisataSumutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Wisata Sumatera Utara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0288D1)),
      ),
      routerConfig: _router,
    );
  }
}

// Kerangka Navigasi Adaptif (Spesifikasi 5)
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});
  final StatefulNavigationShell shell;

  void _pilih(int i) => shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width;
    
    // Layar Lebar (>= 840 dp): Pakai NavigationRail di samping
    if (lebar >= 840) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilih,
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: Text('Destinasi')),
                NavigationRailDestination(icon: Icon(Icons.info_outline), selectedIcon: Icon(Icons.info), label: Text('Tentang')),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }

    // Layar Sempit (< 840 dp): Pakai NavigationBar di bawah
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilih,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Destinasi'),
          NavigationDestination(icon: Icon(Icons.info_outline), selectedIcon: Icon(Icons.info), label: 'Tentang'),
        ],
      ),
    );
  }
}

// --- PLACEHOLDER HALAMAN (Akan kita isi penuh di Batch 3) ---
class HalamanDaftar extends StatelessWidget {
  const HalamanDaftar({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Halaman Daftar (Loading...)')));
}
class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});
  final Destinasi? destinasi;
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Halaman Detail (Loading...)')));
}
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Halaman Tentang (Loading...)')));
}