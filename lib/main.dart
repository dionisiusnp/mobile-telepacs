import 'package:flutter/material.dart';
import 'package:telepacs/screens/authentication/login_screen.dart';
import 'package:telepacs/screens/medical_record/pasien_screen.dart';
import 'package:telepacs/screens/profile/profile_screen.dart';
import 'package:telepacs/screens/imaging/imaging_screen.dart';
import 'package:telepacs/screens/setting/setting_screen.dart';
import 'package:telepacs/screens/about/about_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Telepacs',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/main': (context) => const MainScreen(),
        '/pasien': (context) => const PasienScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/imaging': (context) => const ImagingScreen(),
        '/setting': (context) => const SettingScreen(),
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const PasienScreen(),
    const ImagingScreen(),
    const ProfileScreen(),
  ];

  final List<String> _titles = [
    'Medical Record',
    'Imaging',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: 'Medical Record',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Imaging',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
