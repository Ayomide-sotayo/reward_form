import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../form/form_screen.dart';
import '../records/records_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final _screens = const [
    FormScreen(),
    RecordsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.grey300, width: 1)),
        ),
        child: NavigationBar(
          backgroundColor: AppColors.white,
          selectedIndex: _currentIndex,
          indicatorColor: AppColors.black,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.edit_outlined, color: AppColors.grey500),
              selectedIcon: const Icon(Icons.edit, color: AppColors.white),
              label: 'Form',
              tooltip: '',
            ),
            NavigationDestination(
              icon: const Icon(Icons.table_rows_outlined, color: AppColors.grey500),
              selectedIcon: const Icon(Icons.table_rows, color: AppColors.white),
              label: 'Records',
              tooltip: '',
            ),
          ],
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        ),
      ),
    );
  }
}