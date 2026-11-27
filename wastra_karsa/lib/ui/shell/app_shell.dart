import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wastra_karsa/data/repositories/ticket_repository.dart';
import 'package:wastra_karsa/ui/home/home_screen.dart';
import 'package:wastra_karsa/ui/jelajahi/jelajahi_screen.dart';
import 'package:wastra_karsa/ui/kabar_budaya/kabar_budaya_screen.dart';
import 'package:wastra_karsa/ui/tiketku/tiketku_screen.dart';

/// Kerangka utama: 4 halaman dalam satu NavigationBar.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final tickets = context.read<TicketRepository>();

    return Scaffold(
      // IndexedStack menjaga state tiap halaman saat berpindah tab.
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          JelajahiScreen(),
          TiketkuScreen(),
          KabarBudayaScreen(),
        ],
      ),
      // Hanya NavigationBar yang dibangun ulang saat tiket berubah.
      bottomNavigationBar: ListenableBuilder(
        listenable: tickets,
        builder: (context, _) {
          final count = tickets.unattendedCount;
          return NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              const NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore),
                label: 'Jelajahi',
              ),
              NavigationDestination(
                // Badge: jumlah tiket belum hadir.
                icon: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: const Icon(Icons.confirmation_number_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: const Icon(Icons.confirmation_number),
                ),
                label: 'Tiketku',
              ),
              const NavigationDestination(
                icon: Icon(Icons.newspaper_outlined),
                selectedIcon: Icon(Icons.newspaper),
                label: 'Kabar Budaya',
              ),
            ],
          );
        },
      ),
    );
  }
}
