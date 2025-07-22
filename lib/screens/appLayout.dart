import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hawk_fab_menu/hawk_fab_menu.dart';
import 'package:prospectra/screens/menu/contacts/pages/home_page.dart';
import 'package:prospectra/screens/menu/dashboard.dart';
import 'package:prospectra/screens/menu/more/more.dart';
import 'package:prospectra/screens/menu/offres.dart';

class DashboardLayout extends StatefulWidget {
  final int index;
  const DashboardLayout({super.key, required this.index});

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {
  late int _selectedIndex;
  final hawkFabMenuController = HawkFabMenuController();

  final _pages = [
    TestDashboardPage(),
    MyHomePage(),
    DashboardPage(),
    Center(child: Text('Support')),
    MoreScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.index;
  }

  List<HawkFabMenuItem> get _currentMenuItems => [
    HawkFabMenuItem(
      label: 'Dashboard',
      icon: const Icon(Icons.home),
      ontap: () => context.go('/dashboard'), // index 0
    ),
    HawkFabMenuItem(
      label: 'Contacts',
      icon: const Icon(Icons.task),
      ontap: () => context.go('/contacts'), // index 1
    ),
    HawkFabMenuItem(
      label: 'Offres',
      icon: const Icon(Icons.dashboard),
      ontap: () => context.go('/offres'), // index 2
    ),
    HawkFabMenuItem(
      label: 'Support',
      icon: const Icon(Icons.support_agent),
      ontap: () => context.go('/support'), // index 3
    ),
    HawkFabMenuItem(
      label: 'Plus',
      icon: const Icon(Icons.more_horiz),
      ontap: () => context.go('/more'), // index 4
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return HawkFabMenu(
      icon: AnimatedIcons.menu_close,
      fabColor: const Color(0xFF3FAE2A),
      iconColor: Colors.white,
      hawkFabMenuController: hawkFabMenuController,
      items: _currentMenuItems,
      body: IndexedStack(index: _selectedIndex, children: _pages),
    );
  }
}
