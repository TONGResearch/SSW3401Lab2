import 'package:flutter/material.dart';

import '../styles/app_styles.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'tickets_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  void _select(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(
      index: _selectedIndex,
      children: [
        HomeScreen(onSearchTap: () => _select(1), onTicketsTap: () => _select(2)),
        const SearchScreen(),
        const TicketsScreen(),
        const _ProfileScreen(),
      ],
    ),
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _select,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedItemColor: AppColors.blue,
      unselectedItemColor: const Color(0xFF9DA3B1),
      backgroundColor: Colors.white,
      elevation: 4,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.confirmation_number_outlined), activeIcon: Icon(Icons.confirmation_number), label: 'Tickets'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) => const SafeArea(
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Text('Profile', style: AppStyles.headline),
          SizedBox(height: 24),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.blue,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text('Alex Morgan'),
            subtitle: Text('Travel account'),
          ),
        ],
      ),
    ),
  );
}
