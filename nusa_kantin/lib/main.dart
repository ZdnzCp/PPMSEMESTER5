import 'package:flutter/material.dart';

import 'data/repositories/menu_repository.dart';
import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() => runApp(const NusaKantinApp());

class NusaKantinApp extends StatelessWidget {
  const NusaKantinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const AppShell(),
    );
  }
}

/// Kerangka aplikasi: NavigationBar di HP, NavigationRail di tablet.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final MenuViewModel _viewModel;
  int _index = 0;

  static const _titles = ['Menu Kantin', 'Pesanan Saya'];

  @override
  void initState() {
    super.initState();
    _viewModel = MenuViewModel(const MenuRepository());
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _onSelected(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSize.of(context);

    final pages = [
      MenuScreen(viewModel: _viewModel),
      PesananScreen(viewModel: _viewModel),
    ];

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final count = _viewModel.totalJumlah;

        Widget pesananIcon(IconData icon) => Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: Icon(icon),
            );

        final extended = windowSize == WindowSize.expanded;

        return Scaffold(
          appBar: AppBar(title: Text(_titles[_index])),
          body: SafeArea(
            child: windowSize.isCompact
                ? pages[_index]
                : Row(
                    children: [
                      // Rail dibuat scrollable (pola dari dokumentasi Flutter)
                      // dan skala teksnya dibatasi agar label tidak overflow.
                      MediaQuery.withClampedTextScaling(
                        maxScaleFactor: 1.3,
                        child: LayoutBuilder(
                          builder: (context, constraints) =>
                              SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: constraints.maxHeight,
                              ),
                              child: IntrinsicHeight(
                                child: NavigationRail(
                                  selectedIndex: _index,
                                  onDestinationSelected: _onSelected,
                                  extended: extended,
                                  labelType: extended
                                      ? NavigationRailLabelType.none
                                      : NavigationRailLabelType.all,
                                  destinations: [
                                    const NavigationRailDestination(
                                      icon: Icon(Icons.restaurant_menu_outlined),
                                      selectedIcon:
                                          Icon(Icons.restaurant_menu),
                                      label: Text('Menu'),
                                    ),
                                    NavigationRailDestination(
                                      icon: pesananIcon(
                                          Icons.receipt_long_outlined),
                                      selectedIcon:
                                          pesananIcon(Icons.receipt_long),
                                      label: const Text('Pesanan'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: pages[_index]),
                    ],
                  ),
          ),
          bottomNavigationBar: windowSize.isCompact
              ? NavigationBar(
                  selectedIndex: _index,
                  onDestinationSelected: _onSelected,
                  destinations: [
                    const NavigationDestination(
                      icon: Icon(Icons.restaurant_menu_outlined),
                      selectedIcon: Icon(Icons.restaurant_menu),
                      label: 'Menu',
                    ),
                    NavigationDestination(
                      icon: pesananIcon(Icons.receipt_long_outlined),
                      selectedIcon: pesananIcon(Icons.receipt_long),
                      label: 'Pesanan',
                    ),
                  ],
                )
              : null,
        );
      },
    );
  }
}
