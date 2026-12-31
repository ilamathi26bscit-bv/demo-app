import 'package:material_ui/material_ui.dart';

import 'screens/fees_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/services_screen.dart';
import 'theme/app_theme.dart';

class FeeoraApp extends StatefulWidget {
  const FeeoraApp({super.key});

  @override
  State<FeeoraApp> createState() => _FeeoraAppState();
}

class _FeeoraAppState extends State<FeeoraApp> {
  final ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onOpenServices: () => setState(() => _selectedIndex = 1),
        onOpenFees: () => setState(() => _selectedIndex = 2),
        onOpenHistory: () => setState(() => _selectedIndex = 3),
        onOpenProfile: () => setState(() => _selectedIndex = 4),
      ),
      const ServicesScreen(),
      const FeesScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: 'Feeora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Builder(
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return Scaffold(
            body: IndexedStack(index: _selectedIndex, children: destinations),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: isDark ? FeeoraColors.surfaceDark : Colors.white,
                border: Border(
                  top: BorderSide(
                    color: isDark
                        ? FeeoraColors.cardBorderDark
                        : FeeoraColors.cardBorderLight,
                  ),
                ),
                boxShadow: isDark
                    ? const []
                    : const [
                        BoxShadow(
                          color: Color(0x120B2545),
                          blurRadius: 16,
                          offset: Offset(0, -4),
                        ),
                      ],
              ),
              child: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.grid_view_outlined),
                    selectedIcon: Icon(Icons.grid_view_rounded),
                    label: 'Services',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.receipt_long_outlined),
                    selectedIcon: Icon(Icons.receipt_long),
                    label: 'Fees',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.history_outlined),
                    selectedIcon: Icon(Icons.history),
                    label: 'History',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
