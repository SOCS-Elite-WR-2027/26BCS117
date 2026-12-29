import 'package:material_ui/material_ui.dart';

import 'screens/calendar_screen.dart';
import 'screens/home_screen.dart';
import 'screens/messages_screen.dart';
import 'screens/my_home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/sits_screen.dart';
import 'theme/app_theme.dart';

class HomeSitterApp extends StatefulWidget {
  const HomeSitterApp({super.key});

  @override
  State<HomeSitterApp> createState() => _HomeSitterAppState();
}

class _HomeSitterAppState extends State<HomeSitterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onNavigate: (i) => setState(() => _selectedIndex = i)),
      const SitsScreen(),
      const MyHomeScreen(),
      const CalendarScreen(),
      const MessagesScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: 'HomeSitter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (i) => setState(() => _selectedIndex = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.pets_outlined), selectedIcon: Icon(Icons.pets), label: 'Sits'),
            NavigationDestination(icon: Icon(Icons.house_outlined), selectedIcon: Icon(Icons.house), label: 'My Home'),
            NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'Calendar'),
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Messages'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
